Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102779;
	b=u2bsTb/sVPAYvvT7EiDHO9C4fgS0y0PgiWxljiIY57czO337sqeQbWkBt9xUtHEZtldX
	 HSdflnlLBMvtUWCdPP0cMy0Q8PxUXi/yS5TF6B2q+WzyMinAFjPQ4ywARFJ1xUbaZEkyq
	 KyKmfPKe1u6KVU4XPrAO+RgEvfT7vRqjHLiGKaldYf01tSgn+7j6YCq/NdTgDhMClrNkv
	 73aMg0FdUBuoPClbSxXCS5yLE9Fzri7gYzDZ08bkp++pSJqU5169UTWHE8ZfeUqoUgqT9
	 DCI6rQS/TzYo96FKa2NEz+9uDzWTwc49r99KEhb7GqJUoig+AG7san02CuPcv3Wh74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102779;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=TyUYvMjtDyjCGGaG8EJo8nLSLOXtNLBmAt+Eg3LqjGU=;
	b=g39212teuDT8n32VHjpriB+qmi2asDL7AbgKF3RKt2twfw2/v9PgClpJoQ+KoAxuY9NK
	 kkio6RbEd0g+5uKmbS1z4CawImPgMBpWQKhIKCy0qUhLW1Ej/fSCAuCSSch8eWwiwVJn3
	 Brtwc/l13rERgng6HTgI5CySs3/wOkxGFhCz3wDNrBlbMb3Y4zMOIeRPVgf7jDYNcD0Xp
	 CbJjiSVW5BnJcwxRV4BT/d7IgIUMtZN/v0FHkvBRbe+bVpzr3CDIiZ0EJdgYdgBZ7sDoo
	 DRP+ssIe5JDM29dqdFmN6ljX4w/1yTTgTIeptYqvO72XX8WNce+5GKeCP/DUvqqcZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYbGGAVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E59606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYbGGAVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC4E1F00893;
	Tue,  1 Dec 2026 05:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102778;
	bh=TyUYvMjtDyjCGGaG8EJo8nLSLOXtNLBmAt+Eg3LqjGU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GYbGGAVq0IeJxnkMlvQsh1n3qShFLL+EN/Aa0o8KRXgI+HxdSv/siznTM6rbKfhj7
	 XjRBDH/lfsKmGUXRReEhzrdf93Crp22nkDmXp849rcmNNMpiXMAYnYszSfmz/NGpM5
	 tlzVWjWl6jawl+2iFqTK2h3RMMhtXcdJTSMQYE23nQHgX31sZBefbPQEyezW2R2YtP
	 FkgwALutIV73fgf3am6iuOpXfjebzLDeeeJ1iO5Egx3oquNgzCqCVwBxahFU7dQgRT
	 kvuUGEld/ssd742PwoGzIk68djy5nJ2eYobB+3rp4O3lfLJgfGgRY3+vYIcrCCMKta
	 6aJQM3baD/d2A==
Content-Type: multipart/mixed; boundary="===============8654426544982610197=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c08bf22e45e79b1d7aa9dff6d13003a499b0b30843289aff16bbe30c98bbfcfb@mail.kernel.org>
In-Reply-To: <8880338a36e9af1e3ce6bd5b94ae675f70c62bdf.1796099738.git.memxor@gmail.com>
References: <8880338a36e9af1e3ce6bd5b94ae675f70c62bdf.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 53/73] bpf: Give the unwind label of a helper a second way in
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:17 +0000 (UTC)

--===============8654426544982610197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Give the unwind label of a helper a second way in

TL;DR: On x86, the new unwind stub's nop may let an optimized kprobe on the
preceding function's tail corrupt the return target, executing garbage. Fixed
later in the series; please fold the fix in for bisectability.

> diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
> --- a/include/linux/bpf_unwind.h
> +++ b/include/linux/bpf_unwind.h

[ ... ]

> @@ -99,13 +117,21 @@ do {
>  	asm_goto_output(BPF_KCFI_CHECK(type)					\
>  		 "	" CALL_NOSPEC "\n"					\
>  		 "1:\n"								\
> -		 _ASM_EXTABLE_TYPE(1b, %l[unwound], EX_TYPE_BPF)		\
> +		 "	.subsection 1\n"					\
> +		 "4:	nop\n"							\
> +		 "	clc\n"							\
> +		 "	.byte 0x73, 0x01\n"	/* jnc 6f */			\
> +		 "5:	stc\n"							\
> +		 "6:	sbb %%ecx, %%ecx\n"					\
> +		 "	jmp %l[" __stringify(unwound) "]\n"			\
> +		 "	.previous\n"						\
> +		 _ASM_EXTABLE_TYPE(1b, 4b, EX_TYPE_BPF)				\

In this commit the x86 bpf_unwind_target() is unchanged and still returns
'(unsigned long)&e->fixup + e->fixup', which is now stub+0, the nop.  The
commit message says so: "the lookup of both JITs still returns the start of
the stub, which runs into the first entry point."

Since x86 does not select LD_DEAD_CODE_DATA_ELIMINATION, the subsection 1
stubs of a translation unit land after the last function in that unit's
.text, with no symbol covering them.  kallsyms then counts the stubs as
part of that last function, which need not be on the kprobe blacklist.

Can an optimized kprobe on the tail of that function cover the stub's nop?
can_optimize() looks only for extable keys and jumps into the range, so it
cannot see a ret target such as the stub entry, and nop and ret are both
boostable in can_boost().

For example, if the tail is 'pop %rbx; pop %r12; ret' (4 bytes), a probe at
'pop %rbx' copies those 4 bytes plus the stub's nop.  The 5-byte jmp then
covers stub+0.  A callback that leaves bpf_loop() or
bpf_for_each_map_elem() through unwind_exit would return into the last byte
of the jmp's rel32 and execute garbage.  Before this commit the target was
a label inside the helper, which is notrace/NOKPROBE.

The same intermediate state also contradicts the rule documented at
BPF_CB_PAD_OFF, "A stack walk looks up the insn before a return address ...
that has to be an insn of the stub", because stub+0-1 is outside the stub.

This is fixed later in the series by 6d04b6a4d90c ("bpf, x86: Return to
cancel_goto at cancel_exit"), which changes the nop to int3 and makes the
lookup add BPF_CB_PAD_OFF/BPF_CB_CANCEL_OFF.  Could those two changes be
folded into this commit so it is safe to bisect on x86?  Otherwise, could
the old in-function target be kept until the JIT lookup honours
BPF_CB_PAD_OFF?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8654426544982610197==--
