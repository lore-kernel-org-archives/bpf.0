Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818163;
	b=hrxx3rc6KmBwGOhO4FVWAjvnGuYUFPeQXbpbJEqnRVxbNFZmxmGn8pxFiB45lA8tvcP+
	 SSx+9voOJK5ae6xoqUA+oH4402+XqetpsFAhvpw4ewJIzn83nq0InpvPbGiuHnqV56kP6
	 w70MBQuqLhiuYWnm+Ytu+149dSZnIPBSRCxAYunkTXuo6HgiqLXuC5juDQolL+wxNaUSi
	 +H16M7iq0ZqpEvndn5K6pdvRrdSEQRUXOc4Z1wsPNV32PBR+bL9KxbLGC6ixUnk3MDjU4
	 ILZaL9ynb0fvqJiDEGyVbhKUZoXL3apsM7rkh/MhTODT6YxhZnJRTN55/LxX/pKZ9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818163;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Ix+22mwHz6k0lSU++KPxVdFpubsjLCck+KPwMXaBDD4=;
	b=lIjxr9fLUyQT1ldyfFo1RO2zs48ITha8Glt3MhSNXJ6+hQKEXGjvVAcd2Z0tTTGzf7OA
	 +42uXHo1VXKJA6MuFtsEXlLIYd7uHdAB74AnJ69BdfO034mWqRqDpt7mlNVpnXuF6rO+w
	 S35txJLw/c3kWVVx0ozpYe0cmd+TqbtVthUxMAJxhuiL/FRVJY5kX8lx6VyLlsySM80yJ
	 ckJdct2YhF49/jVeIJf0D77N7LV0W27P1cb6B3LPu5BYGKI3kFblZdd4y2dEdO0XppyBQ
	 lC/BG4oGcG3jUjSnPPTMWQcIsgOk/EjMvJTD8yyYO5WkB2dEqXWuZb/1MIdl82bLrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AD0606A697;
	Fri,  1 Jan 2027 15:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AD0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S7;
	Fri, 01 Jan 2027 23:42:37 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org
Cc: memxor@gmail.com,martin.lau@linux.dev,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: add smp_mb() in bpf_async_update_prog_callback()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814716.715276.4169575633513060662@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S7
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1kKF4UGF48tw4fKw43trb_yoW8uF4fpF
	Z0qry5Kr40qF1jvanFvr18Cay8ua95Aas8Gr93WFyFkFWY9a1fZa4DKF4ayFZ8Cr45tr4r
	Zw4jqFZ7AryUZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUyOB_DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In bpf_async_update_prog_callback(), xchg(&cb->prog, prog) is followed
by rcu_assign_pointer(cb->callback_fn, callback_fn), which only gives
store-release ordering. When prev is NULL (for instance on a newly
initialized or canceled timer or workqueue), the if (prev)
bpf_prog_put(prev) branch is skipped, leaving no full memory barrier
between storing cb->callback_fn and re-reading cb->prog and
cb->callback_fn in the retry condition.

Even on x86-64 TSO, two concurrent callers starting from (NULL, NULL)
with (P1, F1) and (P2, F2) can terminate with cb->prog == P2 and
cb->callback_fn == F1: CPU 1 buffers its store of F1 and reads cb->prog
== P1 before F1 drains, while CPU 2 runs xchg(&cb->prog, P2), stores F2,
drops P1 via bpf_prog_put(P1), and exits seeing (P2, F2). CPU 1's store
of F1 then overwrites F2, CPU 1 reads F1 and exits, and drops its own
guard reference on P1. P1 can be freed while cb->callback_fn still
points to F1 and cb->prog is P2.

Add an unconditional smp_mb() before the loop condition. Converting the
pair to an RCU-published immutable struct or guarding updates with a
lock would also eliminate reader-side tearing in bpf_timer_cb() and
bpf_wq_work().

Fixes: 8bb1e32b3fac ("bpf: Introduce lock-free bpf_async_update_prog_callback()")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked the two-caller
x86-TSO ordering model (before: mismatched (P2, F1) exit reachable;
after: prevented). Not stress-tested on a live kernel.
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37c..08a4f95 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1517,6 +1517,11 @@ static int bpf_async_update_prog_callback(struct bpf_async_cb *cb,
 		 */
 		if (prev)
 			bpf_prog_put(prev);
+		/*
+		 * Order the cb->callback_fn store before the retry loads below,
+		 * including when prev is NULL and bpf_prog_put() is skipped.
+		 */
+		smp_mb();
 
 	} while (READ_ONCE(cb->prog) != prog ||
 		 (void __force *)READ_ONCE(cb->callback_fn) != callback_fn);

