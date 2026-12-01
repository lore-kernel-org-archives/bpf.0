Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103711;
	b=tLPlqICHKRRf2tYtbOkIfL+3z+ykw2mDnu9SVlbD0ySfRHc4BQvlmstftTTdReRCJEfy
	 l2h3mZGr5D64ag0+lM10Uy1O7rJwZCxiXdW6C/MMpzZM0G+DRP5gCXu3BGlQQzTKfHwoQ
	 HMOalP+4pyfDkyS8NgJr7QuyUMn2aRWCi6EMj5WBoT3l+F6t87x6U8bAOmV1JDUZJhNYf
	 0cjFRc/D67Ch0RK20fql1tGIXXI18/VEQq3HX87XyT5eWP+iwk13/l65zHxa3RZcDCm30
	 cfl+cYykQ6uIHRJdJmchwQ4yuN9stGJHwpG73LCfe5rAGcYh+PuF3EwxowQ2UrL5Wvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103711;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=lWQYOx35+IsqLGWycUQTLHUHEbeAPulRqQmilxP+raE=;
	b=vD8GClozccgPJxXj6XtaitZyo+CY3GMnByxrAgD3e0ZiwiiqgREHwaZdoNauMY1QpJ0Q
	 HPoEDMF0cH0oGRRYvli7woUPp8SOUyvzPxG0RityTZc+y4q6xipBWizOPvcQZ2RR5yEwg
	 /8T9ATgC2t/UTMh9ZndSmQc3BbaQ1Rs+US9pPuBgXSTymGMqRdhTRxnuGXfeU7cf3lDc4
	 AyiBcRWMu1MNVsXXCeb3+evImFdLIxJeyX2UAbPxLyRpWERBmJm2377AuPosn0b1k2QIh
	 3FsKyXKGK0mQxkeXCIQ4ZSaGq20IJIaAqtJuWbJn/t+JevnLphc/Y19uQ+0C5Z26UVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnL2zHHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE9F606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnL2zHHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838AC1F000C1;
	Tue,  1 Dec 2026 05:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103711;
	bh=lWQYOx35+IsqLGWycUQTLHUHEbeAPulRqQmilxP+raE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YnL2zHHjOpBq81yVbAVN1MK3aObkJvOe4CRX2QO9WLg4Omg0N6KIJ4cMZOEP+Y4ap
	 A1k8reZ5XQFWPZ88oV3nRwgYndRig3DYBUEHDyDv9qgSGVyw5she+IpDI9rdqCleeI
	 4QVJy4ymZcryT325wQfTlRVkjjAmIrY94EcOPQiZwH+OhkEIxMLoNn6EUWl1J1dt5T
	 wnuos94sdEDfLmQQGroHzDP8hZc4ZzrnNuiE34Y89El7mKJZW4VRxKgQdboyflJxMb
	 QCqLvZouvC7X3EublTea4B/WNGOZQNC/WyV3lqeumn3X04nVP0jaN52Oy1lL+RixER
	 Z30AtlEv8nlIQ==
Content-Type: multipart/mixed; boundary="===============0972673096039840207=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <bdf4fcc10feb0d611df9a110fd8f4cb25f0e66a3306d16af1c8a8519079e38f1@mail.kernel.org>
In-Reply-To: <c7e17d518ecdeffd0b921825802de8b5bc53bcc6.1796099737.git.memxor@gmail.com>
References: <c7e17d518ecdeffd0b921825802de8b5bc53bcc6.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 14/73] bpf: Release locks and irq flags in landing pads
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:49 +0000 (UTC)

--===============0972673096039840207==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Release locks and irq flags in landing pads

TL;DR: Comment-only mismatch: ent->origin may keep the first-visited state's
value, not the lowest, so verifier log text can depend on exploration order.
The emitted pads look correct. A later patch adds the fix.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> +	u32 origin;		/* the lowest 'origin' of the references that it stands for */

[ ... ]

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +	memset(ent, 0, sizeof(*ent));
> +	ent->origin = ref->origin;

[ ... ]

> +			ent = match_ent(plan, &new, !pass);
> +			if (!ent && !pass)
> +				continue;
> +			if (!ent && plan->visited)
> +				return BPF_CONFLICT_NOT_ALWAYS_HELD;
> +			if (!ent && plan->nr_ents == BPF_PAD_MAX_ENTS)
> +				return BPF_CONFLICT_TOO_MUCH;
> +			ent = ent ?: add_ent(plan, &new);
> +			if (!ent)
> +				return -ENOMEM;
> +			ent->ref = i;
> +			for (arg = 0; arg < BPF_PAD_MAX_ARGS; arg++)
> +				ent->nr_cands[arg] = common_cands(ent, &new, arg, ent->cand[arg]);

Is ent->origin really the lowest origin of the references the entry stands
for, as the comment in struct bpf_pad_ent says?

ent->origin is only set from ref->origin in ref_ent() and copied in
add_ent().  When a later state's reference matches an existing entry in
visit_refs(), only ent->ref and ent->nr_cands[] are updated, and ent->origin
keeps the value from whichever state reached the site first.

For example, if a lock is taken at insn 9 on one path and at insn 5 on
another, with the pointer in R6 on both, and the path through insn 9 reaches
the site first, ent->origin stays 9.  That value is what match_ent() compares
in the origin pass, and what print_ent() logs as "spin_lock@9(...)", so the
log depends on exploration order.

The emitted pads look correct since origin is only a matching preference and
log text, but the field does not match its comment.  A later commit in the
series, f0052bda37ba ("bpf: Check pointers for NULL in landing pads"), adds
"ent->origin = min(ent->origin, new.origin);" at this spot.  Should that line
be part of this patch, or should the comment say it is the origin of the
first visit?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0972673096039840207==--
