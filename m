Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273536;
	b=XxongYzhUmqk/2TFecIEBOesqIrx09cCpWNQ3NKhQ4PKK9eLB+a6UTCLtU3Mk78GnqcE
	 e4a4DxOlBwCCT3/fKCGW90EfLksRrtRMB1/itT0qIGSAZ8RfmhToKxRwgrUkhrZyajyFF
	 STk4h/LlokRbPVhpmy2lHOcCX7wWOTx8iR7tUDGJ/2N7mR/6V1dFg36Iq97fI5lpgfkJI
	 /2KSw9snTZ4yOHOlVuegHtlBaY/TaUn+26MlRlmT2sOfngEqGk8tUyUH0EY1NDHieFZd7
	 QCvihPHaVL2W/uu5LOJ7YbeM75Id0RbbjLLOFuWZa2gp617twLaACFomt/Tc2Q0NE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273536;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U6T5d5WegADc8pcoV1EsM3531d0yE/TN1HWIiy1hX4g=;
	b=Y5jgLQhomJWISRTQkP97sjKmLnYEbiu4USamcc0u+tYNmDkkYjrdTRaFFmIJIBm9lrTG
	 ca+so3immzPzHcmFH4AbHoLnSwLNzqFx37iG2pIOAM4fGSo6ApYM3khG1IjbowEik7FYa
	 4AclB69fnCA98Pro5SzGUSpSZTkhKAr8rZqNjArIJRwaY2AfDAayc8fRsS2GDZwuvdWgI
	 r46wMnNMRSrNY7WUe6XVeO8X923MQ1bYumBttciqEWy/wZ4D/MlOTJcw6NxgqoNXmF3LF
	 E7ZA8mgSgZL3UvmfInpUvYWN3eMqw3XmZpFMcbvG/1x115I8b3qBMTnDZg036wN/tZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bug08enB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5E7606A31D;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bug08enB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821B01F00936;
	Mon, 14 Dec 2026 18:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273536;
	bh=U6T5d5WegADc8pcoV1EsM3531d0yE/TN1HWIiy1hX4g=;
	h=From:Subject:Date:To:Cc;
	b=Bug08enBIDnNfS/7NUFZ+gIBLKJ0d0RgM7x9vU6RGUEIjf1zW2sYBu1n0oFXVle0F
	 qI1D8EvkEokalJhVaQmeOSZB6ma5EBs4nhbqNIg2ZaADv9cNtOy0fRQuHYw3gqf0zj
	 Yg/fohlDeFAUgQzd6CisCRkCliWald7Q6j54STe5/9N32pll1Kzr51z995zMRojF8J
	 uRGALzcYDaFPNimNw8ogdSttqBWxrqSo4+DeBYZRvJs6D/Ak0u6S3NjBWhul7dXls0
	 Zs5G6a60PVah6V7JMLSB99bIiHhVq8TqMHPasb+v19p3ThvBQ/9AP3RqOTV6DTDq69
	 QS0PvrdH+GsiQ==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Date: Mon, 14 Dec 2026 19:38:13 +0100
Message-Id: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MwQrCMBAE0F8pe3ZDE0XBq+AH9Coeks3WxpakJ
 K0Kpf9uoj3OMPMWSBwdJzhXC0R+ueSCz0HuKqBO+wejszmDqtVRKnnAd4g9DoF6yyP60Op5mHB
 vTopMTVYqA/k6Rm7d58feoLle4P4v02yeTFMBy8zoxGii9tSVqtBio8VGi7KBdf0CBHb42KkAA
 AA=
X-Change-ID: 20261214-work-lockdep-nofault-3b72cb0cd12b
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5552; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lISwbvhQm8vVw0E+vDFLSSehofV9MYEV6X/S0yJgIcg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeoXROGg2fW7e1OUojRVP/6A9L2jzbVDHX5o
 nP2tc8LD7uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qAAKCRCOsFbVPuyx
 LUVoEACTCzMuU+TSs5Vmnj0eOxaRZRUTX9m0NEznDJwV8r/89Qheqtbx4EKxhEvRpjl53L59DIN
 MDQgDOSHRiN2x3ZfJrkrhNt3SGPOm6559EH7nenGbj0F5RqqEzrDWJXCvacWywE9eNeV/vFECcz
 Z96zySDgB8gU1+RhSO/IhHD2Yj/N8qLkr6AktHJsw++TQy1zv3vAU+g5CPKKdUcR9VOJuUUPOBf
 Nvi30ckF+an7Q4s7tk/fzBHqMq7CeSCCd7btoQaD/ZYPc7jTetcof2w67sDpL6IP16+JkftGMmF
 fTpO6fz94QUYbHWv6akFu1AI8sY4TQpq6Fkes0oRFWzQQ1fTsAhvEP9RmE52+n/+iiPm3XoPVa0
 s/KSVYLwquUaPgG1zR7F6jd7u/AQj2EZxv76wo0EZZxMPEXs1lAVVHyX95xHabVG4sAXgwfwQbS
 GQSTYfOUqX9bgnWaisQCKgLuebO+vt4CeDi6h0CRSUmf3zO6WtxapO3z02rCKn+DKHyPeDZfJIZ
 5jDio+0oMC9KhtsFNZwvMllImtxVRRl5x+GRxwpH9Vo4GJu5wCnEuX11WoVKEKwynp3El9BqSk4
 ytFm/SWVIR0lRUH/Hist1tr2iNGeIki+PdGClKfgoKC7dEZK60XmAT+rouaiOSTbj2Ish6bptOX
 280eAvbRqJYRY9w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Hey,

I'm not attached to how we solve this. This was the most obvious
approach to me but I'm not a lockdep expert. So guidance welcome.

A page fault on user memory can take arbitrary amounts of time. If the
memory is backed by a FUSE filesystem or registered with userfaultfd the
fault only returns when userspace wants it to. A dead NFS server does
the same. A lock that's held across such a fault is held just as long
and everyone who needs it is blocked.

We've fixed the same bug over and over by moving the copy outside of
the lock:

- commit 5820f140edef ("userns: move user access out of the mutex")
- commit 0da74120c534 ("selinux: move user accesses in selinuxfs out of
  locked regions")
- commit a3fdd924d88c ("net/smc: fix sleep-inside-lock in
  __smc_setsockopt() causing local DoS")

The list really goes on. vfs-7.5.procfs and the recent getdents series
deal with the same bug class.

Currently we have to go and remember which locks must never be held
across a page fault and nothing notices when we don't. So let's teach
lockdep about it.

I want to mark a bunch of locks that way that simply should never ever
be taken across page faults. And we have seen that bug over and over.
I want to add infrastructure to start enforcing this. For the VFS it is
especially crucial but there's other kernel consumers as well.

might_fault() already takes mmap_lock for lockdep and the wait types
make sure that a mutex isn't taken under a spinlock. So add a wait type
for page faults above LD_WAIT_SLEEP. Taking mmap_lock needs it and
sleeping locks still allow it while they're held. A lock that's marked
with lockdep_set_nofault() doesn't:

	mutex_init(&foo->lock);
	lockdep_set_nofault(&foo->lock);

Other sleeping locks can still be taken while it's held. But if
mmap_lock is taken or might_fault() is called lockdep reports an
invalid wait context:

	[ BUG: Invalid wait context ]
	foo/123 is trying to lock:
	(&mm->mmap_lock){++++}-{5:5}, at: __might_fault+0x3f/0x90
	locks held by foo/123: 1
	 #0: (&foo->lock){+.+.}-{4:4}, at: foo_write+0x42/0x100

Lockdep doesn't see all page faults though:

(1) The unsafe user access helpers don't call might_fault() on x86,
    arm64 and riscv. So user accesses between user_access_begin() and
    user_access_end() are invisible to lockdep. powerpc already does
    this. Do the same everywhere else.

(2) A page fault in kernel mode takes mmap_lock with
    mmap_read_trylock() and lockdep skips its checks for that. So call
    might_lock_read() first.

Both are compiled out unless PROVE_LOCKING or DEBUG_ATOMIC_SLEEP is
set.

This also marks namespace_sem. It's a single lock for the whole system.
Every mount operation takes it and so does anything that walks the
mount tree: mount(), umount(), move_mount(), pivot_root(),
unshare(CLONE_NEWNS), statmount(), listmount() and /proc/<pid>/mount*.
A page fault while it's held would block all of them. statmount() and
listmount() copy to userspace after they dropped it (cf. commit
cb54ef4f050e ("fs: don't copy to userspace under namespace semaphore"))
and seq_read_iter() copies after ->stop(). So let lockdep enforce that.

I'd like to mark exec_update_lock next. We really shouldn't take any
page fault while holding it. exec takes it for writing while it
switches the mm and the credentials. Most of /proc/<pid>/,
perf_event_open(), kcmp(), pidfd_getfd(), process_vm_readv() and
friends take it for reading. A page fault while it's held stalls exec
of that process and, once exec waits for it, everyone who looks at the
process. It was added in the first place because cred_guard_mutex was
held over waits for userspace, page faults included (cf. commit
eea9673250db ("exec: Add exec_update_mutex to replace
cred_guard_mutex")).

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (10):
      uaccess: add might_fault() to user_access_begin()
      x86/uaccess: add might_fault() to user_access_begin()
      arm64: uaccess: add might_fault() to user_access_begin()
      riscv/uaccess: add might_fault() to user_access_begin()
      mm: tell lockdep about page faults in kernel mode
      lockdep: add a wait type for page faults
      lockdep: add lockdep_set_nofault()
      mm: give mmap_lock the page fault wait type
      lockdep/selftests: test the page fault wait type
      namespace: don't allow page faults under namespace_sem

 arch/arm64/include/asm/uaccess.h  |   1 +
 arch/riscv/include/asm/uaccess.h  |   1 +
 arch/x86/include/asm/uaccess.h    |   1 +
 arch/x86/include/asm/uaccess_64.h |   1 +
 fs/namespace.c                    |   2 +
 include/linux/lockdep.h           |  33 ++++++++
 include/linux/lockdep_types.h     |   1 +
 include/linux/mutex.h             |   3 +-
 include/linux/rtmutex.h           |   3 +-
 include/linux/rwsem.h             |   3 +-
 include/linux/uaccess.h           |   9 ++-
 include/linux/ww_mutex.h          |   5 +-
 kernel/fork.c                     |   2 +
 kernel/locking/lockdep.c          |  32 ++++++++
 kernel/locking/mutex.c            |   3 +-
 kernel/locking/rtmutex_api.c      |   6 +-
 kernel/locking/rwsem.c            |   6 +-
 lib/locking-selftest.c            | 162 ++++++++++++++++++++++++++++++++++++++
 mm/mmap_lock.c                    |   4 +
 19 files changed, 267 insertions(+), 11 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-work-lockdep-nofault-3b72cb0cd12b

