Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274408;
	b=gYXlSarLEquOtTjrrlDAAsJa8keQy+fleSxQ8qzbpcG5e0xORMXQd80uLhvjAjYQ4H1B
	 JcAYcavOoRURahipCmLGxLR0K40gjqu525cUwzMVGCE/zSImA0jjOUDkOZuu2WM6/C9v/
	 icYFtSpu2K/KKnLYLTpDz+d9q168PBsIWxK6PxgnWVrB2gJAZPu2cyYqhisKMw+oD9zFF
	 Tgcjp+iXj+W3CoQNzVncoSvNxpmCMIGmvUbxRy3WPuwm/ykai4oyRSsbdcV82/M6vm16g
	 S8G2tEZmaH7lZpSyjKnK55A6kBQRTf9D/tcF0gclXeVvhZ3VDzwCflo9mVUtoBIL9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lWJLrOWVt58Zk1YnM7pbjCQLfR2G2synnUiMksb4dlw=;
	b=1wA99yIVPsJ2J0tQiocogOujvHFyRB7YG1vAblXbcMeXgPAVLhmMKeT6z6C6bmrV7qPy
	 qOPjz/2X4qGifS9kT/UvmByedrm5BMxt9OHTTfpLlOJofP2mMOk+euAD0yGaRKnkCbfS5
	 AWIv1NTiENPRirQJEZR7Pa/cX6K3T9m+pgRDgaRZ3NW02uv/8XSMCu9trT10Az7r8FsFZ
	 i6NjNOcWthO6rxvA4QLWd7TcoTaBE10B2IL1OUvHZFUXBp2XbmUZfJl/+emK6CO6In9hx
	 luchzcLl20aNphjIqPGer6+CPvxj/p1dI4rxdTmGhBzZ0oldmGssMHpi0B8pg0tyXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7y8+xNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A8F606A31D;
	Mon, 14 Dec 2026 18:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7y8+xNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6C61F00936;
	Mon, 14 Dec 2026 18:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274408;
	bh=lWJLrOWVt58Zk1YnM7pbjCQLfR2G2synnUiMksb4dlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7y8+xNdwJeKksJNh3x3JkwjMNM4ep9YcCox6VQj9YakxRQKqRjF3urubxcnBntrL
	 Dl6m+44JLB2LXvllBDdRwTv2oesf32jrMRTHsGJPa+V1el62IukSugINLiiOdmW6XT
	 trV6mujTaz83GwACaGbpUoPS6fjrneCTWj8soX6fsxsCgOVV8PX/WNr9xuEZ923QMz
	 WNB6QDtFOlPEITmVTGOd1IDvMw7P0EYuvE8w11ek9E5blZB/ygq212yx3bd7v57skN
	 G66zZt+AYCAPGcDoYVhDrFAt/pEtGpt+3MxvNfD78i+2ojyKO/4lpDJLpd1kz/fzXl
	 Mlz8fHM5Dxf0Q==
Message-ID: <sashiko-outbox-269309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 07/10] lockdep: add lockdep_set_nofault()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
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
Date: Mon, 14 Dec 2026 18:53:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] lockdep: missing graph_lock() in lockdep_set_lock_nofault()
  loses wait_type
- [Low] lockdep: unmarked class wait_type writes in
  lockdep_set_lock_nofault()
- [Low] lockdep: lockdep_set_lock_nofault() dirties shared lock_class
  cacheline
--

commit 80caa41abf99e797073db3e2e97d1af356fa0d4f
Author: Christian Brauner <brauner@kernel.org>

lockdep: add lockdep_set_nofault()

This commit adds lockdep_set_wait_type() to change a lock's wait type
before first use and lockdep_set_nofault() to mark sleeping locks that
must not allow page faults while held, updating any already-registered
lock classes for the lock.

> diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
> index c3dc84a7cef26..f86768f33666a 100644
> --- a/kernel/locking/lockdep.c
> +++ b/kernel/locking/lockdep.c
> @@ -5040,6 +5040,38 @@ void lockdep_init_map_type(struct lockdep_map *loc=
k, const char *name,

[ ... ]

> +void lockdep_set_lock_nofault(struct lockdep_map *lock)
> +{
> +	unsigned long flags;
> +
> +	lockdep_set_lock_wait_type(lock, LD_WAIT_SLEEP);
> +
> +	if (unlikely(!debug_locks))
> +		return;
> +
> +	raw_local_irq_save(flags);
> +	lockdep_recursion_inc();
> +	for (int i =3D 0; i < MAX_LOCKDEP_SUBCLASSES; i++) {
> +		struct lock_class *class =3D look_up_lock_class(lock, i);

[Severity: Low]
Can this loop miss a lock class that is being registered concurrently on
another CPU?

register_lock_class() copies lock->wait_type_inner and
lock->wait_type_outer under graph_lock() before hlist_add_head_rcu()
publishes the class into classhash_table.  Because
lockdep_set_lock_nofault() walks the hash table without graph_lock(), it
can race with a concurrent registration:

CPU0                              CPU1
                                  register_lock_class()
                                    graph_lock()
                                    class->wait_type_* =3D LD_WAIT_FAULT
lockdep_set_lock_nofault()
  lockdep_set_lock_wait_type(...)
  look_up_lock_class() -> NULL
                                    hlist_add_head_rcu(...)
                                      <-- published with LD_WAIT_FAULT
                                    graph_unlock()

The newly registered class then stays at LD_WAIT_FAULT, silently defeating
page-fault wait-context validation for that lock class.  Acquiring
graph_lock() around the subclass loop, as lockdep_reset_lock_reg() does,
serializes the update against register_lock_class().

> +
> +		if (class) {
> +			class->wait_type_inner =3D LD_WAIT_SLEEP;
> +			class->wait_type_outer =3D LD_WAIT_SLEEP;
> +		}

[Severity: Low]
Are these plain writes to class->wait_type_inner and
class->wait_type_outer safe against lockless readers?

check_wait_context() and print_lock_name() read both fields locklessly
without graph_lock(), and print_lock_name() reads wait_type_inner twice.
Mutating a published struct lock_class with plain stores creates a data
race that can trigger KCSAN reports or torn output in print_lock_name().

Even with graph_lock() serializing writers, these stores need WRITE_ONCE()
paired with READ_ONCE() in check_wait_context() and print_lock_name(),
loading wait_type_inner once in print_lock_name().

[Severity: Low]
Does writing LD_WAIT_SLEEP unconditionally here dirty the shared
struct lock_class cacheline on repeated calls?

When dynamic per-object locks call mutex_init() followed by
lockdep_set_nofault(), every initialization writes to the read-mostly
struct lock_class that check_wait_context() reads on every acquisition,
causing avoidable cross-CPU cacheline bouncing.

Checking whether wait_type_inner or wait_type_outer differs from
LD_WAIT_SLEEP before writing (and before taking graph_lock()), as
mark_lock() does for usage_mask, avoids dirtying the cacheline once the
class is updated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D7
