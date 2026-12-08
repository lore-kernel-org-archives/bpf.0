Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754843;
	b=CsGSfOfxXuBC6RtWJ5BRQWYX6oIzD+uzw7b6LzBR2cKo14RBxRwWiTYMJIM1bUjVmt8Q
	 QHAeH6RTF1my/3tynH2Cf/U6HxCQ+ST0PaOYKN6cQKM/uBe40Ktdn2aMnIQAVLO0XIgpq
	 Yxx1UP5ixiKQICyd+uxVBTdbGySpY1sYZ+2AzkddgVnBKNeAGQzSnSRXiNluZmRbVxvYU
	 rHHqzQ3eG856ZF8huvoinJ6vCO+YjQOlEILBzeKMh+SdtoYp9DdCN1iRoAPMhwQspEjIe
	 Rl5IoMpqpwIB6cJNAWH71DeASGG0AjnuDVC8qxlCKHYUKJt11FeIC+p3OU4Ey12r8+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754843;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=XlQcSU3xigURAdkAbdXdPibTUq1XnMBLn0GVwG3KA5U=;
	b=2HBJylQW4k/2UsCec3tS1wLXDe7lwUEw0bcvUHR7Vp4Al8QOKyw7YdrMsdLeZkMbwJsm
	 nAH4FDdYxUH2dE7w8l6cTaXLye3ncvFrHgy1nkiQWXdYRB6HnpjiBHNVy1o/EgemFApbU
	 zAfvSdd8g2fh4AF8oIi815FeeLMBVv/vhsKEahlMKaM0VDcTz+4EjkA7evOmahE+qTCUF
	 WhjUy8iN+iqhLQP7A0yNdisDT3DGe6qDhu0hhLGC57NfgRqdgwfUOr1Yq8Rm/mgTKgD7X
	 c2933onh3VfdH9ct0Z5MhtcdFoiGXSki3dqIcHK7reTacU/cRF0jf3zsLL5uGf9pdXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVdjZmta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF33606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVdjZmta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0763F1F0092B;
	Tue,  8 Dec 2026 18:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754843;
	bh=XlQcSU3xigURAdkAbdXdPibTUq1XnMBLn0GVwG3KA5U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gVdjZmta2CMJ3uDkxalUhOMjMEJ3S+8mjx20CFR7IHpsPEObIXMR57d7+iL/MnquH
	 +aASLsp3DRJzdhQELSy/RKT0z2wiq/I6Zfv/CBq9Oto3JUJ9gu6jsCPdEwP97t3xqu
	 A+q/NlZCYEDjqsi9odaQv8zJPGeURGbjMgzXp9Q7LkUnApPGFYbBJpqo5Cdgx6jFHH
	 la5wcB/R2RD4sbQKsEOovYO4vXAUmpCgKVz1TcC+GegF1DYfC9lmF26nxD4enwKZr3
	 qwULXIVxCnbtmvpdpE1O5MAzp+Gq5gkrs6aBYCunxnuJ34iVG+7Uupm5v7hSDf88Is
	 e54VnEI0ND92g==
Content-Type: multipart/mixed; boundary="===============6066859674154674754=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <6ceadc38dcd129db89e61efd3e3dca25f70e65e63eaf47b96d342960039ac362@mail.kernel.org>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-1-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-1-92919eb64f08@toke.dk>
Subject: Re: [PATCH bpf-next v7 1/6] bpf: Allow BPF_*_GET_NEXT_ID permission checks to pass with bpf_token
From: bot+bpf-ci@kernel.org
To: toke@toke.dk,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com
Cc: bpf@vger.kernel.org,toke@toke.dk,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 18:34:03 +0000 (UTC)

--===============6066859674154674754==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Allow BPF_*_GET_NEXT_ID permission checks to pass with bpf_token

TL;DR: Nits only in bpf_obj_id_capable(): the err variable is never assigned,
so it could just return 0, and the name "capable" is misleading because the
helper returns 0 or -errno rather than bool.

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c

[ ... ]

> @@ -5114,21 +5114,50 @@ static int bpf_prog_test_run(const union bpf_attr *attr,
>  	return ret;
>  }
>  
> -#define BPF_OBJ_GET_NEXT_ID_LAST_FIELD next_id
> +static int bpf_obj_id_capable(const union bpf_attr *attr, enum bpf_cmd cmd)
> +{
> +	struct bpf_token *token = NULL;
> +	int err = 0;
> +
> +	if (attr->open_flags & ~BPF_F_TOKEN_FD)
> +		return -EINVAL;

[ ... ]

> +	if (!bpf_token_capable(token, CAP_SYS_ADMIN)) {
> +		bpf_token_put(token);
> +		return -EPERM;
> +	}
>  
> +	bpf_token_put(token);
> +	return err;
> +}

This isn't a bug, but err is initialised to 0 and never assigned in
bpf_obj_id_capable(), so the final "return err;" always returns 0.

Could err be dropped and the function end with "return 0;"?

Separately, the helper returns 0 or -errno despite the *_capable name, while
bpf_token_capable() returns bool.  Would that make this caller read the
opposite of what it does?

	return bpf_obj_id_capable(attr, BPF_BTF_GET_FD_BY_ID) ?:
		btf_get_fd_by_id(attr->btf_id);


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48127577617
--===============6066859674154674754==--
