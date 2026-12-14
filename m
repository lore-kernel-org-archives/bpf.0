Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273577;
	b=J9gZ/uA1vcus3b5I6cjYhpA+UZrLEY9Gdv00sEnSM4HGWRU8eyRwp1UvhYwgzdRNj7j/
	 9Uh4sFJ9mT1hgNiMtMaWaZZHSGTFw84MxOfojX8CymQzEjtgImaP3NWMMk/PIhusRG/kl
	 CY5M09LY5zjssrLUA9ifZ+c74nGOoZpbesygc40hZ+JSYmxzpwHMz1iXiqeRJCCUEOD7V
	 2N8GDrORvQeMoZFu5MaVotFGQ4nW8qSm5xSU44XM0o+gTjLLmAE+fO1DbMoVM+ITrD0Nf
	 LesqQVhqbRUn/ToB0jyCQRlhn7dFG0D4VCKkWtSKCohsOg+X9pu1j4i21oDqnZgl9Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273577;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eoLgawF6+9TCKCq03cFe5BeOw9mayPIUGtHYhMgFFbs=;
	b=3mXTcOkyqF8RNF3GTD/VcKfF0hm58jyOHJKqlXyxQGId6Tn+mVxmCQ2wI8BHbXtFbHuL
	 lI8XN22Ms84XTaE0n1XbnyyldF4W4xVlSZxuoM7c49mWXYETkrjAPIJsWgOieQADdyP9O
	 trg/zPxs5rerA6CB22uoqWyjLNxgYLRIEeLEp1Np01TMrhi/8EZRaF1pwDOxR0FNhq+pO
	 gwXC+BxWCu6rlMgcb1m5c01mqFnzHAWAST7tgGeckaVH6eKFbVj8KJG12ola0gHVytH9V
	 Fi3Pb7AoFE9c5qYL4Xqc9fn6dMiHw9jOCz1/6lHNZ4r4FCFRwXlADRNcVAzTBifSh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Moio3WQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B10606A327;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Moio3WQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB121F01569;
	Mon, 14 Dec 2026 18:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273577;
	bh=eoLgawF6+9TCKCq03cFe5BeOw9mayPIUGtHYhMgFFbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Moio3WQujCG5jqwZIQTiq7yMn6XQriRzMXZot31x2zC+yiAJ8YeoCFyWccNhLSrVs
	 nXH4FR4qtZXqwPPkugL2lOV+y4ekG+LUluMARSSOG3+zUIN5AtrdCAds0ADMn8tzzA
	 2jOPWYUx2ImWGDP4K5BpYauT/LIClBFbN+EZhyGIXJI1/Ql9ebx12IdwotlVSGmHTc
	 mEPdDtre4FiIIdvVm1CC+hXSqT/7V+oyaDc9/jbcc1eAMxUA3lVrMyLPg0z8sG5bO/
	 Q8ePJVMzIaeTJXVkY4HSIBPoFxRtpbLBKO1JW8L3vGSE1OQwA0vj67zQrI3IsetmG3
	 2z/dqXZc38EUQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:22 +0100
Subject: [PATCH RFC 09/10] lockdep/selftests: test the page fault wait type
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
Message-Id: <20261214-work-lockdep-nofault-v1-9-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5448; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mwtuXjxR2cY1oCiXWDtyDKLXGNtECM4d4HsJul8SIZ4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe3YNw4lFI2uslZY91JYcgsWzQY/XwSYXwT/
 20/lJpZWGuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3twAKCRCOsFbVPuyx
 LQ+OD/4s2tRYmWp4ltPFuVulJktjtA6BJmVuLWDF6jAJ3c3HzeVR1V3rhPeYr5p2Qg57Eg4zy5y
 tt6VLWT0iOAuyQqvT/ZrVeLuYRJaq30YVbBxOfIHin9wcW5vWGL9mD/NL6KG+xTeR6wsiMgEjPv
 XPVKfo/jPIh32sn9jKMs8MPcb9IhSf2Qk3LZOZ7LrEDF+5+d4wcLl+iEqf9bo5ei8kdx2HOuGYl
 43/dr6AQmFhMXj2jT2+bObm1m3SYdbj6UWCEdZekZWdwnVlpq66QESJz064f5A7CZjE8QozOryj
 Hq+yhaZaAbeQcPhiasU1mxgCtZP4lJiWdvOA69+ANzIJLnXxahYI++cjydyr2HhKiVE1r9sL2mo
 9x+MbFlmsEL+HezqgSDz2Xozu3RO6Wy6c/j5pkJkYUCtTG95thye4o2eKL5wW+Bn3rriYWCk3UT
 QhqEEZtne9WtoCYuDiLzVWAh2uC1oycLwZKFSbUjok8/NpAULNqy7ezEUNtJnn2cXd5eH/jSU/h
 Vfh/Ho8vooo9AjrDnbvaQMhjQ1f1VQXK0LGzw/N2sCf45UtL7na7aZ62QAymVkFlN7IUJQExrpu
 UGqBwT+0kE01AK6fDE/SSe2ltWD7YrYk1hvAKRTl5/0fZ6y2ivdTJK4wuqkL0vhtS1ps7zQzEM8
 TAKRUMTxDuTppZw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Make sure that a lock marked with lockdep_set_nofault() behaves like a
sleeping lock that doesn't allow page faults:

- it can be taken under a mutex but not under a spinlock
- a mutex and another marked lock can be taken under it
- a lock that needs LD_WAIT_FAULT can be taken under a mutex
- but not under the marked lock, not with another mutex in between and
  not when the marked lock was taken with a trylock
- a trylock of a lock that needs LD_WAIT_FAULT is fine
- marking a lock whose class is registered already works

An rwsem with LD_WAIT_FAULT stands in for mmap_lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/locking-selftest.c | 162 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 162 insertions(+)

diff --git a/lib/locking-selftest.c b/lib/locking-selftest.c
index c3d976c801bb..a84b5b1a3dad 100644
--- a/lib/locking-selftest.c
+++ b/lib/locking-selftest.c
@@ -2643,6 +2643,166 @@ static void wait_context_tests(void)
 	pr_cont("\n");
 }
 
+/*
+ * A lock marked with lockdep_set_nofault() is a sleeping lock: it can be
+ * taken wherever a mutex can and other sleeping locks can be taken under it.
+ * A lock that needs LD_WAIT_FAULT can't. mutex_A is the marked lock, mutex_B
+ * is a plain mutex and rwsem_A stands in for mmap_lock. reset_locks() resets
+ * all three after each test.
+ */
+static void nofault_locks_init(void)
+{
+	lockdep_set_nofault(&mutex_A);
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+}
+
+static void nofault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_nofault(void)
+{
+	nofault_locks_init();
+	lockdep_set_nofault(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_spinlock(void)
+{
+	nofault_locks_init();
+	spin_lock(&lock_A);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	spin_unlock(&lock_A);
+}
+
+static void fault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void fault_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_trylocked_nofault(void)
+{
+	nofault_locks_init();
+	if (mutex_trylock(&mutex_A)) {
+		down_read(&rwsem_A);
+		up_read(&rwsem_A);
+		mutex_unlock(&mutex_A);
+	}
+}
+
+static void fault_trylock_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	if (down_read_trylock(&rwsem_A))
+		up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_after_use(void)
+{
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+
+	/* Register the class before the lock is marked. */
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	lockdep_set_nofault(&mutex_A);
+
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_tests(void)
+{
+	printk("  --------------------------------------------------------------------------\n");
+	printk("  | page fault wait type tests |\n");
+	printk("  --------------------------------------------------------------------------\n");
+
+	print_testname("nofault mutex in mutex");
+	dotest(nofault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("mutex in nofault mutex");
+	dotest(mutex_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in nofault mutex");
+	dotest(nofault_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in spinlock");
+	dotest(nofault_in_spinlock, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex");
+	dotest(fault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in nofault mutex");
+	dotest(fault_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex in nofault mutex");
+	dotest(fault_in_mutex_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in trylocked nofault mutex");
+	dotest(fault_in_trylocked_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault trylock in nofault mutex");
+	dotest(fault_trylock_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex marked after use");
+	dotest(nofault_after_use, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+}
+
 static void local_lock_2(void)
 {
 	local_lock(&local_A);	/* IRQ-ON */
@@ -2950,6 +3110,8 @@ void locking_selftest(void)
 	if (IS_ENABLED(CONFIG_PROVE_RAW_LOCK_NESTING))
 		wait_context_tests();
 
+	nofault_tests();
+
 	local_lock_tests();
 
 	print_testname("hardirq_unsafe_softirq_safe");

-- 
2.53.0

