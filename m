Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274685;
	b=mwxQ1rOkH6XfTg3Q6njRIvWvNsE9zTAoxVaAGrTmqWD3xMuj852AJ5QOliYnGxuDjTuC
	 xn7HpOoOoJHKaITekpO0fLftwAJu23TbKZExzGyBTZWrlZz7S0GPWeqZVbu+qXyqfssZD
	 G7WgqumFkca710CYt+zRQUfh5flL1k2WqZRxgFFHaxmBoEbrKaUUFNTtJvFV4+moKPA7D
	 Lp9XVl4HaAroDwAYStyF45J5ZmkuPS0CEiExRTWyRwt6oruo+LKswWT60Ip18r/Pt1El/
	 4mWFll3wqFZ8sTTlPY6A4NQJYfTUFcSzFFsw1VOyzKsi8CLnThfJl4wH4Yraq9aZNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YFY0cpXqgOwztD+QbFUtMADZE8QSBAIlWjJzK0A9XAg=;
	b=OD6uNmew2Jox7Vq4MFtvBeqo4ju3HQ0WBfiKxA5Jtk2wqr/wgx9netqRIZDdwZab9Iio
	 gx8qzum/HeoFM9nL1Zvyq0B0c/z+cJyW1qLVaSzSlrf6DqtON02syicg2BqMLlzdwCNPT
	 pJhS8w4PxHsBSgGKHD1ygEIXzkhacJH3vsS3p2QkPRkMQTq8pVKmWj6luQnRHoTlW6kow
	 BU4ZDz5TmxrXoE3XDN621SDgMEAbZ53teAiD7nLgHBNxu8518De2USq5ZPZyRMVvrw4di
	 FNajBTZGmNuVw2DFLGTOG6d3tDV0YPYjhrLFn5iVIEhmFl7UX4nzR/74b90Qd0wZyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThtUyk6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D142606A31D;
	Mon, 14 Dec 2026 18:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThtUyk6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601011F00936;
	Mon, 14 Dec 2026 18:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274685;
	bh=YFY0cpXqgOwztD+QbFUtMADZE8QSBAIlWjJzK0A9XAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThtUyk6Pwzq5nev+/eTU9dzpjAUY6PB3QHz9wjBDBRK8tpIxt+D20DqvwM4SDG67X
	 SIeHwIm1mASq9AS9ZM4tYW9A0gDWjmclvt1J2CssXCJukcfEN9gYsKBBtD81jEPaC4
	 B/E8041DkSFYlm6ja6Br/5fD0TYCgUUwj2qIMoGMzl9r3WGPZQCnPMk65ri0Co6B+7
	 35X8MGRDz2BN/1YyLnyakmXasfcYSIIXaO412b/BbNW6pwO8OiBPg5Ck+RtKg4Ht2B
	 k2MknrUO9F8eqYSLta3BONlqNXDi0oKNme0v0sch0w1VTCRA4C1k0qZB4Rph5B56Xr
	 Zx8zTzS6VO48w==
Message-ID: <sashiko-outbox-269315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 10/10] namespace: don't allow page faults under
 namespace_sem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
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
Date: Mon, 14 Dec 2026 18:58:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs/namespace: lockdep_set_nofault() splats on sleepable BPF
  LSM hooks
- [Low] fs/namespace: nofault namespace_sem splats on
  btrfs_search_slot() tracing
--

commit 0631a39e9f5a74cd05766effda3cbfb6b80da3c2
Author: Christian Brauner <brauner@kernel.org>

namespace: don't allow page faults under namespace_sem

This commit marks namespace_sem with lockdep_set_nofault() in mnt_init()
so lockdep catches page faults taken while namespace_sem is held.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 25e196c051263..7f15b4f206f4d 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -6481,6 +6481,8 @@ void __init mnt_init(void)
>  {
>  	int err;
> =20
> +	lockdep_set_nofault(&namespace_sem);
> +
>  	mnt_cache =3D kmem_cache_create("mnt_cache", sizeof(struct mount),
>  			0, SLAB_HWCACHE_ALIGN|SLAB_PANIC|SLAB_ACCOUNT, NULL);

[Severity: Medium]
Will lockdep_set_nofault(&namespace_sem) trigger a lockdep splat on any
sleepable bpf lsm program attached to sb_statfs or sb_show_options, even
when the program does not read user memory?

Both hooks remain in sleepable_lsm_hooks and run under namespace_sem,
such as in do_statmount() -> security_sb_statfs().  On entry,
__bpf_prog_enter_sleepable_recur() and __bpf_prog_enter_sleepable()
unconditionally call might_fault() before running the program:

kernel/bpf/trampoline.c:__bpf_prog_enter_sleepable_recur() {
	...
	rcu_read_lock_trace();
	migrate_disable();
	might_fault();
	...
}

__might_fault() calls might_lock_read(&current->mm->mmap_lock), so even a
sleepable program that never touches user memory will hit an invalid wait
context splat and disable lockdep, contradicting the commit message.

[Severity: Low]
Can sleepable bpf tracing programs attached to btrfs_search_slot() also
trigger a lockdep wait-context splat under namespace_sem?

Reading /proc/<pid>/mounts or calling statmount() on a non-top-level
btrfs subvolume holds namespace_sem across btrfs_show_options() ->
btrfs_get_subvol_name_from_objectid() -> btrfs_search_backwards() ->
btrfs_search_slot().

Because btrfs_search_slot() is in the error-injection list and not in
btf_non_sleepable_error_inject, check_attach_sleepable() allows sleepable
tracing programs to attach to it.

Entering the sleepable trampoline calls might_fault(), which triggers an
invalid wait context splat and disables lockdep; those programs can also
call faulting helpers like bpf_copy_from_user() while namespace_sem is
held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D10
