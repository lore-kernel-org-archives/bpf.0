Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711073;
	b=qAn0BEVX4SnJ9rgV69NdUXKzj8ecxkoZQFZ6rKArZKfS8l0jSQ2LK3Urv+uzRkOrJFQR
	 7yWrY7ECWc+7iQ/PyEsThFn/+/io+jh4zbpyrlJ0l/Oy99jj3miltENqFjqRWBLj57WYJ
	 R+ktcqwZoB1Z9bfiwCuqveiapLqrkCZCAsb25dyfWZyK7ugjXlMaDGgOcJcfTJm0fTVIz
	 LarVPAPMAihtvI87PLwhohtzGh5J3ZWIc1evv1ix0YMI2XZITfcRJYNCWAMnllHtQUeaz
	 L46JOnLC/OLbed/wzWwNsgeySFo/06ajUxktln5j2NLCahFXVagcwYV488IkLFYFkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qb+SZDiyKlkaVja62EC92ARajxKqurBTbyglTdNUI08=;
	b=JY52qCTDZ/zHvDvCG7SngYFlr4c+R1Iig3kyiZhCPZ1vvlnBPd9SpCrBZDCA8aLIxEjn
	 gHE5+3XsJ/Pfuc1PlnrvzhkplwFKPuLPHjKQdj1fc5lTbnPlu4R+qS3JzlTrhPFdTeFmh
	 xN++U+u4ENCODFfWZ/BzBqjo4ncWPx6cWGHg4Wa2yelJt68uJ0ciF4SuDEMO62KvgzCf0
	 /c0uXrWpmbb7QnYNLMIjXBs6S20FWMmFpkPzA1KK7ZwERsBv7fSZY/XfTs/9kS2Do3ocx
	 7G9PSUzewIa2diDjSvArQXs18WfcjNzr0vmsv/hxlSmIPfx9H9x6lgHnWr8/zX9v8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sxzk1fYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3248A606A32F;
	Sat, 19 Dec 2026 20:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sxzk1fYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1A21F000D9;
	Sat, 19 Dec 2026 20:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711072;
	bh=Qb+SZDiyKlkaVja62EC92ARajxKqurBTbyglTdNUI08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sxzk1fYcvgegICPjvmkh0fEUc6JhkmquwbUGoRzacZUNEJ8EgNXDWvi5Hl6uoxHFF
	 SAHHyJmK3h3TPO1h50OkOOIBi+bPctAu8W63GGcNYtTAGlOjNmbTMxlsa7IY85uLf8
	 AFbbEnSecI72aRkxWR6GBciWaxhLTDynNYk1PJcbgWs5/1SXlH3LnbUvtrTpBYYkA8
	 1fbNs7u1yBkZlFRTy90wjeUMQPVwzx1gFcCoRzNy6D4H/q0zAgzqvqnjcWHn6WDvp0
	 3plnsHHoDcflrsB5nidADMK02QiUtEl5RtsJ1EXCk6P8I+S6z1lIIVe9k6keyeaxLn
	 lcJ1TY3fIiCPQ==
Message-ID: <sashiko-outbox-279809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted
 hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: bpf@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261219192910.1142731-5-bestswngs@gmail.com>
References: <20261219192910.1142731-5-bestswngs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 20:11:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: dead prog->aux->dst_prog check in bpf_lsm_func_proto()
--

commit 5edd86cc26feb1ba02a8f3afe3db582b6e7f7126
Author: Weiming Shi <bestswngs@gmail.com>

bpf, lsm: Reject sk_storage helpers on untrusted hooks

This commit adds bpf_lsm_sk_clone_security to untrusted_lsm_hooks and
rejects bpf_sk_storage_get() and bpf_sk_storage_delete() in
bpf_lsm_func_proto() when prog->aux->dst_prog is set or the hook is
untrusted.

> diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> index 1e2acb7581e70..c21b2280bd861 100644
> --- a/kernel/bpf/bpf_lsm.c
> +++ b/kernel/bpf/bpf_lsm.c
> @@ -269,8 +269,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const s=
truct bpf_prog *prog)
>  		return &bpf_inode_storage_delete_proto;
>  #ifdef CONFIG_NET
>  	case BPF_FUNC_sk_storage_get:
> +		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> +			return NULL;
>  		return &bpf_sk_storage_get_proto;
>  	case BPF_FUNC_sk_storage_delete:
> +		if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> +			return NULL;
>  		return &bpf_sk_storage_delete_proto;
>  #endif /* CONFIG_NET */
>  	case BPF_FUNC_spin_lock:

[Severity: Low]
Can prog->aux->dst_prog ever be non-NULL in bpf_lsm_func_proto()?

bpf_prog_load_check_attach() rejects a non-NULL dst_prog unless the program
type is BPF_PROG_TYPE_TRACING or BPF_PROG_TYPE_EXT, so an LSM program never
has prog->aux->dst_prog set.

For freplace (BPF_PROG_TYPE_EXT), check_attach_btf_id() calls
bpf_check_attach_target() before switching env->ops to the target's verifier
ops, and bpf_check_attach_target() rejects extending BPF_PROG_TYPE_LSM
programs with -EINVAL.

Both prog->aux->dst_prog checks are dead code, and the commit message's
mention of rejecting freplace extensions is inaccurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192910.1142=
731-5-bestswngs@gmail.com?part=3D1
