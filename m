Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202021;
	b=2BuQWHc6BETlIrp7uOGxN5sg3pbmAEaZnmxgB9hUSXhUtzy7eDoAKiqG1cBo2+AOaa7i
	 PxhzzhokzN3WhjJXwa3EBToal46ekyGXkzHjZLzuoWLRMfcKX+ihUdGdw/5Zg4Iv7KqjR
	 IBtHdVgDt4uOLBpZEVOlz007ANue4P2QRrC2YtY0ywargjUK3mnSsYzE1d/zAxQSTU9S9
	 tzYxdmbHQLERyqlp9Z/D+DWtAOQoDRJLqn0+zFfozeMGqu4W/08umCcRXDCP2HAfDHzrw
	 /VujUOaFRL8J3QTdgjqnHZaG8E1VmuFl+C6AlzC4XgfeEOZLrmu51IxXCGU3TukexBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fmGZuJa4j56GOTeEAoTxfHrRypS0rjqYyr0S0NwX3fw=;
	b=l0SaV+JSRwoSCvwCGEQuxuO23MbMt+IYTCSfvMG8FLMG9PDevmUU7ffyqymIb1gLL3F/
	 Ihs35IihK1GhmCCbc2X2xISVg6tMoD1w/OAQF01UM/oOJDOkHGqR2u1M1jHUr0SMTnVGF
	 hbc4Jg6NaAubTS6q2Lt7xVoqZg3sd4F/pD5eFDyyRWIB6MZDCiEFy8daPMhYzDYXlCiR/
	 FUPnO2F2Ukcf87bgHSAf8rOovpzglhHTa0ixLGNREkvK+CgQeplAMGtn+nbzkpDihhkZU
	 xgc68f7uc5RuOov/G2Tw8+TU3zBVSLaLeWp/nS4lyXs5HsC062gIq8nc2akQEh9xteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckAioPGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFB9606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckAioPGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1294F1F01562;
	Sun, 13 Dec 2026 22:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202021;
	bh=fmGZuJa4j56GOTeEAoTxfHrRypS0rjqYyr0S0NwX3fw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ckAioPGNYj5ZQJO6QGHZJ3T9uuBvXBIW7E12cqRAu+UupTezOhdTAf2NZ2vboCjA1
	 56P0stUhPDBL6txZDDA5tiWdIBEWDZljtf3F8FbCqPsrbV/BZ6KkSZZq/O/+cIJDjY
	 B6MpM7SQQHhyr9S3ye9LeaGVZmRzmrfSmAasjoKY+oajD3En5Ovd+tizYU3lQSIbRw
	 2rhD4w06ou5Ls/smbq9WpjUNJcWD+FcBzy/oYmsnj34DmUESapc5O9SpmnCow6zDKs
	 yfsFsOi7I1CTUQ3uXtiPKPD3pKQ7NlxPnyUWhZpzD/1B7yndgMD98CAaf8+V9bfMX8
	 9bLo7qcsTMpLA==
Message-ID: <sashiko-outbox-267373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 13/22] resolve_btfids: Move the excluded names
 to a deny list file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-14-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-14-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:47:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: apply_deny_list() skips callee pruning on duplicate
  symbols
--

commit 0f8925cd1c2e6e99e023c93fb469fd43215169b0
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Move the excluded names to a deny list file

This commit moves the hardcoded excluded function names from
excluded_by_name() into fmodret_deny.list, adds 63 more functions, and
applies the deny list in apply_deny_list() so that pruning also
propagates to callees whose errors a listed function returns.

> diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve=
_btfids/fmodret_calls.c
> index cd21cf37a3f08..14ea20af0e70e 100644
> --- a/tools/bpf/resolve_btfids/fmodret_calls.c
> +++ b/tools/bpf/resolve_btfids/fmodret_calls.c
> @@ -302,6 +302,27 @@ static void find_callbacks(const struct scan *s)
>  	}
>  }
> =20
> +/* Prune the errors of the functions in fmodret_deny.list, and those whi=
ch they pass on */
> +static void apply_deny_list(const struct scan *s, bool verbose)
> +{
> +	static const char *const names[] =3D {
> +#include <fmodret_deny.h>
> +	};
> +	struct call_site self_call =3D {};
> +	struct prune_ctx ctx =3D { .call =3D &self_call, .reason =3D "deny_list=
", .verbose =3D verbose };
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(names); i++) {
> +		const struct image_func *sym =3D image_func(s->img, names[i]);
> +
> +		if (!sym)
> +			continue;
> +		self_call.callee =3D scan_func_at(s, sym->addr);
> +		ctx.caller =3D self_call.callee;
> +		prune_call_targets(&ctx, &self_call);
> +	}
> +}

[Severity: Medium]
Does calling image_func() here skip deny-list propagation to callees
when a listed function name appears more than once in the image?

image_func() returns NULL whenever two or more ELF STT_FUNC symbols
share the same name, including static and .init.text functions.
analyze_func() still collects call sites for duplicate-named functions,
so skipping them here leaves their uniquely named callees tagged.

For example, fmodret_deny.list includes static btrfs alloc_workspace(),
which collides with alloc_workspace() in net/ceph/osdmap.c when both
CONFIG_BTRFS_FS=3Dy and CONFIG_CEPH_LIB=3Dy are built into vmlinux.

Its callee alloc_heuristic_ws() is uniquely named and not listed
separately, so it stays tagged with -ENOMEM.  An fmod_ret program
returning -ENOMEM there leaves total_ws at 0 and makes
btrfs_get_workspace() spin forever.

Iterating over all img->funcs entries matching names[i] instead of
using image_func() would propagate pruning to those callees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D13
