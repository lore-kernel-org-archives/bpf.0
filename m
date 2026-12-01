Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102736;
	b=wbTGJKwSqadWGOXs2OQUuV/h6g4op7rwWN18t41MqLvXEJWW2o1dCT8wNu6fIa59V8wA
	 CEXhwY91A8dTvJvjWseM/KAuaia58RXQBQCdx+tQ4fovAVkIn3DzHtfoJe39zx2MPuoVO
	 89Mhg1TnC9YwmafDjLs9UXDNjMVJeo3jXIJG9FckMh/zhc6q43e3OmwojNRIZHMRKyvH9
	 kl5ovCqDuG0nrHYv6+lJrQ133X9oR1yozXHzzYI2kv+NZeaI2MOrHjbemoAWCR0jSHg08
	 tuitaD4ml4urU+9KbMoio+ZKceO9B6URkT3PDOPxhV9+92M0KcpGIlmdwUvUSRVZRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102736;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=w+UxDGHHLwmA0FElcg9BngElUEKAvRufjx85FgX6IoI=;
	b=Z6Pm2YVkrlBEY1vrZ482C/ON10uWefXHm1WSEZJt+b3ld8YBW4x/hXOF77uhnHqdrcyX
	 UQi06xkt8AkKG+oRCFSeNr96bsf1BxDFFbQnUqkmtqFm3b/Ndy8LzcodnYdTXDY/srOYZ
	 JLEHKTd2aPX5+JX1OMPT3rMfwNbxHxDo/OayYUP3FfcMsqvpQzXeZ0IcGi1Eb965xUW6G
	 H8blAw10odfGB8CH99eHBNRe1RYcb9SJ9HOxePeUVXWzjLM4QNCczzvvmNU1ojUGgbnvJ
	 Ce4bBtsaS9NZ4HJMSLy+K8K5X0xCJLrbB9R+FUFC7OoUC3ShEgSRLwI+IFMec8zV6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4DT9ObH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CE3606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4DT9ObH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F06E1F000C1;
	Tue,  1 Dec 2026 05:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102736;
	bh=w+UxDGHHLwmA0FElcg9BngElUEKAvRufjx85FgX6IoI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=P4DT9ObHnwJCCZ84iEzBR2p0k8L+hyIDfn7ylkxPsvYAyZPLepkYNOv2pPWYQ4G9n
	 1hMmX3gVfAzDTkcfVNaR7qcxQNgtHQPh6N1cx1Lu+5y2B30wAQjBhUpL1Hc/SKDXHR
	 JKp7zEVZNp3gCjyVw7yLd7ZfqdSvd6+9eRzHnhebI1MERqvFzbJfY57uui5gkUDH3l
	 vHfHMEZ/IMWlSD8Lf6Lbvth12x8StVJ6YTLo4r+aqdH2V9d0wh0YqsY9D11/L1uOgu
	 vv9r9FQTPBylXdHCLIHMcrYLxjQUNeLqdKlp4u7JQj7dBFW51tT5cyCEV6Ci8rnzFv
	 DNlXfPuvfDZXw==
Content-Type: multipart/mixed; boundary="===============0037660726134232158=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e8c4c406e4cc99a5792424b873c96b91eea11566ac56fca4891cf7449871c0e2@mail.kernel.org>
In-Reply-To: <734a4b633e84835af238cb69140e099b2c9e7be4.1796099737.git.memxor@gmail.com>
References: <734a4b633e84835af238cb69140e099b2c9e7be4.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 02/73] bpf: Require CAP_PERFMON for unwind_exit and unwind_goto
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:35 +0000 (UTC)

--===============0037660726134232158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Require CAP_PERFMON for unwind_exit and unwind_goto

TL;DR: Nit only: the flow_drain() comment change in verifier.c is unrelated to
this commit, isn't in the commit message, and describes frame-leaving behavior
the function doesn't have yet. It may belong in an earlier patch.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -21507,7 +21496,7 @@ static int check_loop_guard(struct bpf_verifier_env *env)
>  	return err;
>  }
>  
> -/* The states that the insn pushed go where they were pushed to. */
> +/* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
>  static int flow_drain(struct bpf_verifier_env *env)
>  {
>  	struct bpf_verifier_stack_elem *elem;

This isn't a bug, but should this comment change go with f1003a022189
("bpf: Let a state leave its frame at may_goto without an exit insn")?

The new comment is not mentioned in the commit message.  It also describes
leaving a frame "at a site", which flow_drain() does not do at this point:
every pushed state still goes through
bpf_flow_deliver(env, &elem->st, elem->insn_idx, ...).


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0037660726134232158==--
