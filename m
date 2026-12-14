Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274375;
	b=QEIZMig0JiJynwgVDjNmYwJ1NLwArvitFE6SH8djuCbM6i2m7aMxzwTdYErt8H1IYYod
	 V/JzCleOh0fmSOLet85I5fjHyLw+Qs9AEDir4x4+bDcVfGyMS6XxblWxt91U4MTRs2yNy
	 hRiS4ZYS6zQU9YhrE03qh5GmMZo30ojO6COyXGf1jb4Ep2i2OoOWqGzTEYAWGyGna8z+M
	 2yvxN6rZ21EeHHR/vevwW2coQwCfSioWFjAf1yIPjMVXUDzH2+6RiNekF+WXLG/WWyo/I
	 Xi6VrKoAQHrVkMk3IQY4X9Bp+pMenZeZz0CZt4IpSMz2nVdzq7EruhcjcS+8YIoCt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HrmYH+Jkp7WP3y8IUEu0Fq0PN1Z1SKQXOekwxSxjrGU=;
	b=bjTW6OrlzuNdW3T7ZvsaCAXjs+1Z6ceZGcyCIxkg5VdsGCMWNqabX9+1RO478S/OuvSv
	 1kNnEaV9xkReMYbITbtLZVLVfSWViWGQS2/rS3T+gs7Qm4Y9MX3lx0gqXedv1OeZJCW+M
	 DBhkAa6tyB/mVyF/tLwOeBwSOM6DmuzSYrE2+xRduoyhV9zBcdDAP04VTV/+/rYHpLqud
	 4IZcaEUr7mN1TWlLNUJRP8hi01n+faotep5OnwALr1oLhm/xkWVvDsrxzHA66wSTB2nPW
	 BC5bKKMeRc4VXVFpG78UfsxvE0m9FaYwyO9/UlBtTUpxklc00VRhCgXtAOguvW97pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oyfl28/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA36606A31D;
	Mon, 14 Dec 2026 18:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyfl28/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DCD1F01564;
	Mon, 14 Dec 2026 18:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274374;
	bh=HrmYH+Jkp7WP3y8IUEu0Fq0PN1Z1SKQXOekwxSxjrGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyfl28/ljgKi01/Mw6NnN/5AdAW4+r1lzPG8jDwQWU2vqFXxahaPS40b+1SrL5I4Y
	 9tfjDydTOoKn06JD0I4Ki21XiSp4Kd5ybObeWCYIL+sjxMbufMGKtdtBbmIg4OGrbA
	 b4DZJspUy5l6lUz/Ask6CB/LUB6nhg01zbebweqXG/tFy9p9qI1Lbyi4pqfdMTQIg7
	 U5gjtobAalNBPSQ1cim10cafzr91Heb/pwi4jokU/sskMycW+CBupRUNgSfBJMNmMs
	 9D+0NSgFcqYiJIbIMY8wn20/EbGVtrVEabl0h9akl3h4xMr9bRky/JuHDu5cbuvDQk
	 2k/T6BpC0B6xA==
Message-ID: <sashiko-outbox-269305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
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
Date: Mon, 14 Dec 2026 18:52:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: might_lock_read() runs before search_exception_tables()
  check
- [Low] mm: get_mmap_lock_carefully() skips might_lock_read() when regs
  is NULL
- [Low] mm: arch fault handlers miss might_lock_read() on kernel faults
--

commit a08e750ce21a018937bdbc2143398d50c93367d3
Author: Christian Brauner <brauner@kernel.org>

mm: tell lockdep about page faults in kernel mode

This commit adds a might_lock_read(&mm->mmap_lock) call before
mmap_read_trylock() in get_mmap_lock_carefully() for kernel-mode faults so
lockdep records dependencies against mmap_lock even when the trylock
succeeds.

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 83b7d3ded0dc7..9cf9706c872b2 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
> =20
>  static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct =
pt_regs *regs)
>  {
> +	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */
> +	if (regs && !user_mode(regs))
> +		might_lock_read(&mm->mmap_lock);
> +
>  	if (likely(mmap_read_trylock(mm)))
>  		return true;

[Severity: Medium]
Can calling might_lock_read(&mm->mmap_lock) before
search_exception_tables(exception_ip(regs)) trigger false lockdep warnings
on unexpected kernel faults?

Non-extable kernel faults return false on trylock failure and never sleep
in mmap_read_lock_killable(), so faulting while holding mmap_lock does not
deadlock.  Because might_lock_read() runs blocking deadlock and wait-context
checks, it can fire a spurious lockdep splat or panic under panic_on_warn.

On 64-bit RISC-V, even recoverable KFENCE guard-page faults enter
handle_page_fault() -> lock_mm_and_find_vma() before reaching no_context()
-> kfence_handle_page_fault().

Guarding might_lock_read() with IS_ENABLED(CONFIG_PROVE_LOCKING) and
search_exception_tables(exception_ip(regs)) would limit it to kernel faults
that can actually sleep on mmap_lock.

[Severity: Low]
Should this also call might_lock_read(&mm->mmap_lock) when regs is NULL?

When regs is NULL, trylock failure skips the exception-table check and
sleeps in mmap_read_lock_killable().  Callers such as
copro_handle_mm_fault() on powerpc and force_user_fault() on sparc32 pass
regs =3D=3D NULL, so lockdep still misses them on the uncontended fast path.

[Severity: Low]
Do the open-coded fault handlers on sparc64, microblaze, and UML need the
same might_lock_read(&mm->mmap_lock) annotation?

All three enable CONFIG_LOCKDEP_SUPPORT without selecting
CONFIG_LOCK_MM_AND_FIND_VMA, so uncontended kernel-mode faults still miss
lockdep tracking in do_sparc64_fault() (arch/sparc/mm/fault_64.c) and
do_page_fault() (arch/microblaze/mm/fault.c).

The same applies to get_mmap_lock_carefully() in arch/um/kernel/trap-mmu.c,
which UML kernel uaccess reaches with is_user set via maybe_map().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D5
