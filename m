Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102756;
	b=V7ySk6shrQQjS/Jo2w/xdcE3A6kbcjepUAoIAvVSqa055WI402uzVqcr+XJMH7PcvL5G
	 4+qyXfQyL3sa+c7QOXijZXeq7Ftejo8fU+6RfgI1Hgg1CWxLuDJoEKUXlH8rJoJfrXU22
	 s/8qIgHX3DkMGYcKMef6WBRoMBl4JPh3mBQeemyHYWrXlsytttd317/xO93Sl6dtNO5L4
	 446qELvGqQZNBfYAVISGzp8ecyiyYr4L2IRLu96Dbtd/nx4zSs/bn5kCz+AavjCYeLMA6
	 m3HHrzetEGn3PQPnyOs7Xlx9y9J1C7LC6ulVdjOXH/dg5h5WbpZpoKwL9Wef/RDDRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102756;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=yjZg/EcZPukbX7acR/LaTKiPoOXKPq+7/di5k7+Wt/4=;
	b=ayRU+imT3fT0WcGiloUTevAVclndJwyIfqkBmP83bYQEQXMZApMYPBSKg43sWjk+GUmj
	 pUAX7YPxwCvlfLyY8cQ8TPNBPd1QQDlp3Q5qprzdxTldVToWwiKrXA/PJ9Rslqk/V+UTS
	 RJo6zLxMHQhuKQjI5bT1B4/IRTFI5rFkK5M7uDtMToX7hphZQ5GEKWHyGoJPyiIpDLY8e
	 22jVfx7pRfmIwzIoDgNLnY3qBG7ZQyiLoyN/fJe2kDEYnq1LmY6eKawB1XuciZTT15mgc
	 8x6R6oAfZRqE9xXbElONM9ewJojE6Q9XhK8QzNZeKcZJ4MhqgCs166V7phdwQtaoOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox6Dp8HR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC2A606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox6Dp8HR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2421F00893;
	Tue,  1 Dec 2026 05:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102756;
	bh=yjZg/EcZPukbX7acR/LaTKiPoOXKPq+7/di5k7+Wt/4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ox6Dp8HRPGNic9tD1f2GupFaACzYnMhGNlPvplaUarY66QF6+cXQ7cNUliC2NvnMf
	 ismg6yFSq29TS0eYxE93d9R0wVdF9kCs3pDNTlpGtuilV77Sgz5k0UOrzMGCjEICFZ
	 ISTfNsJ8CUBCnNHlNqF54mDL6Psizha4F+17XiAgA0cm+oqvz3k4CiJ1paOqnQCy28
	 iDPoC4myDW3a10nuO3G8AwtTUTQijY7AzkVkZdelDt+TTBxWKEpJveIDcyjZU4/lYv
	 eT1gX7DaTQuZq3Tq6rIEGM/maDDrcKOtmoSj3NuxnZf3nNDqqNin7L98e5Kc+AwPFZ
	 f1HnwtvHd+9kQ==
Content-Type: multipart/mixed; boundary="===============1307931675708710845=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7f30017d9d11e2063f9b45ca79d929442e277aaeb12d954104911f7f10fecb8e@mail.kernel.org>
In-Reply-To: <883a9ff65366f6b2c07484aa438929846ba5aec2.1796099737.git.memxor@gmail.com>
References: <883a9ff65366f6b2c07484aa438929846ba5aec2.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 26/73] bpf: Use hidden slots for a pointer that has no location at a site
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:54 +0000 (UTC)

--===============1307931675708710845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Use hidden slots for a pointer that has no location at a site

TL;DR: Nit only: the new no_place field in struct bpf_pad_plan could use a
short comment saying what it holds. No functional problem is reported.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h
> @@ -560,6 +560,7 @@ struct bpf_pad_plan {
>  	bool failed;			/* a state made the conflict an error of the pass */
>  	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
>  	u8 sections_differ;		/* bit per class: the states differ in the number */
> +	u8 no_place;
>  	u8 nr_ents;

This isn't a bug, but could no_place get a short comment like the one on
'conflict', saying that it holds the enum bpf_pad_conflict that
settle_plan() reports unless hidden slots hold the pointer?

visit_refs() stores it, plan_take_slots() clears it, and settle_plan()
returns it as the error reason, so a reader currently has to read all
three functions to learn what it holds.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============1307931675708710845==--
