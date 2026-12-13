Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203598;
	b=v1j2fn6lgQ/mQQXAC7ym+iive8IEwhV3884Emcoze5Ry7SzYFaAIEGpf8VVC3slx/acJ
	 3yX6dQnOaMsErotpyLaeR6phHCO4+JlH8581ivcH4egdWh7K89/xKi4ouj/QsyIDTBMG9
	 eGkHJP3fG2uD9ZSEQGd889oE3zA+naBny5z6cnRklv2uCgXQ8n0nt+hvDs0q2zRaru4cg
	 uJIU3vrGNvSCXL+LAwciatftgNp8qQVdH6151H6tDFlGe/uXkQu/VzfdyXsQz/YPYv5jT
	 tyTw5Wa9g1lmYipKp6EmPRyCpdBNaR5GyKyC2E5HCXWHOMj3H9e0XM3M6o3D3V4JbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203598;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=RUwLbAUHx64bL8s84Ez95eolzwU+T+31vAHrAoXKYgw=;
	b=L/pnQCZA263enWer8gnIABCDo09vwwvYt4TGi+TKn2PZVwisA6yoa9gyaWdx25mcZOe/
	 h8ArLdXcPJ+Nub8ZzbaNn6OmqgpeO9rUJORqUUxuHqgFnYQtv/qnfBWYncbBqnkoCU4yA
	 t8Y9QtghLRo1NO+/EI9JZ/iiIByULTMqAQJjEbtfn16Kwpba81/elBvzHt7xpDdy4cpyR
	 28Ub/kxygPgGxidSqSoxG/SoeSO7aYEe+m+DL97XFJBfMxGZVNaI5XTg+hS5vU+jnbnyh
	 xh4XlHoLp2I+39jcMzGQXUe7J+Lu0e5ISJvlNOjw5QoDxhXmClLm32jkTbJ152yQThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fqQ/afSt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2839606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqQ/afSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7A91F00936;
	Sun, 13 Dec 2026 23:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203598;
	bh=RUwLbAUHx64bL8s84Ez95eolzwU+T+31vAHrAoXKYgw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=fqQ/afStv7KezWTOqrQHPupcxuLJxPdSLbOI0+2qmUYM8qyosslCdDafvhcC2kXV+
	 rJo2QDYEcsLyvDTM0h9OTAU9l59VMbjaOWyDuQL46tY84Aca8hfQmbJW0DEgbK8yAF
	 GumsKOWqmPEZCE8YNO70oOZwnfBAk7q/wR4N35YxaeFk0N9M699COBAsTO1IHlkXQG
	 sffjFLrSH4FiyWEhB/K3/YWG+BNuookzvwbWhD+8FAKc5ZmR8U+RO7uN2T0ve/gFbC
	 HqmbIN+FgMGZvhvIV5lN6/PZ6qd6n4FyQFj4gHu+2uCY3yDpSwhnNgAZc0bbzokNhY
	 FkJKzsMF2V2vg==
Content-Type: multipart/mixed; boundary="===============6469299544538379421=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <13ee6c6feb3d97b9cc0c96a5ebc6fc177a88627cf5d25534690946a5fa7e8d9a@mail.kernel.org>
In-Reply-To: <20261213223126.3689016-7-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-7-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 06/22] resolve_btfids: Untag functions that must not fail
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:13:17 +0000 (UTC)

--===============6469299544538379421==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> resolve_btfids: Untag functions that must not fail

TL;DR: Comment nit in text_insn.h: the new "trap" field is described as BUG()
or WARN(), but it also covers CFI and UBSAN traps. Suggests rewording the
comment; no functional problem.

> diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
> --- a/tools/bpf/resolve_btfids/text_insn.h
> +++ b/tools/bpf/resolve_btfids/text_insn.h

[ ... ]

> @@ -65,6 +65,7 @@ struct text_insn {
>  	/* The registers which it reads. TEXT_ALL_REGS if the decoder does not know it */
>  	u32 uses;
>  	bool load;	/* It reads memory */
> +	bool trap;	/* BUG() or WARN() */
>  	bool sets_flags;

This isn't a bug, but is this comment accurate?

text_mc.cpp decode() fills the field from LLVM's instruction class, which
covers every trap instruction:

    ti->trap = d.MII->get(inst.getOpcode()).isTrap();

The kernel also uses those instructions for traps that are neither BUG()
nor WARN().  On x86 the kCFI check traps with ud2 and clang UBSAN uses
ud1.  On arm64 these are all brk, for example BUG_BRK_IMM, KASAN_BRK_IMM,
UBSAN_BRK_IMM and CFI_BRK_IMM_BASE.

The trap_or_retry rule in walk_path() still works for them, because a CFI
or sanitizer trap is reached through its own conditional branch on flags
that do not come from the tracked return value, and that branch resets
err_branch.

Code that trusts the comment would treat a CFI or sanitizer trap as a
WARN().  The later commit 829e085daf80 ("resolve_btfids: Untag functions
that are not expected to fail") had to add is_cfi_trap() ("Do not treat
the trap of a CFI check as a WARN()") when it used insn->trap for its
first-WARN rule.

Could the comment say something like "a trap instruction, e.g. of BUG(),
WARN(), CFI or UBSAN"?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49174511310
--===============6469299544538379421==--
