Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821253;
	b=14Jjbr1RxW1G1AUrXsxqzekAxbt91+rDOeWevFGsa9UakYafvxniVTWRg1WtW1ns1l9A
	 He8tUtTn1gkq6P+W5RD4lIs6jIFLACvg5wZ+MTxpZor2gtz8kH4chEyBnKpHU0xBznsnT
	 luwDOQJvbC+vaH7tNSqOfOzsRxkxOCtOmRsJyKFpJ/8YhdzqAX3GmQxeft+ZaM5C6VKY0
	 RL0yYyFqEzLJ3ZWiVz7irlH5vz7LSSrVO2NM64hyRtYMQUkkoBwWIerc94vuqm8iulI34
	 F04SJOx2LJIgDcrzfohYpBMx5a30CdqWIzkGwye00XhfbHSeZq1Aq7qNAgAkXuC4Tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b5CKgZap+Qiv55/WSNAp/bd74koaGfhQFv2LYdSYHt8=;
	b=UNPcYSTmdYB+aERA1aQxxNluDBjqOl0sxNakwa61vmqL0XIacnOFyHA+M0sZo78nCooJ
	 5Oi8VR1M4Rlq1bynQx1i+JaGxaVhKsvYi3Ncbsv/ZyQw3vuO4YTP7bNltxKJ6CxruFC8Y
	 SEAOQPMRG9UOHr0N+0tqvDrPfHSxZPvoqVuRJiu5G8y/XWP0E5QBY/XLIzNpTXd19b+Dz
	 jNifdh5+dM8r0nvDHov7ViK+nXZbaJlx7S9NQvJQulDBZA/9H6eOTGtxRin0WvRiGkOw6
	 RZNhem4kBrcFoFC+xhQU9Uig0OslbuteDdHRojwqH8UYo2aAu9MkaXD1+AgVRkY/Xkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY+UaoiJ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BE0606A682
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 13:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BE0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY+UaoiJ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so666439f8f.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 05:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821251; x=1797426051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5CKgZap+Qiv55/WSNAp/bd74koaGfhQFv2LYdSYHt8=;
        b=WY+UaoiJjSq4Pi5QdRL7fjXzFcBosABaxT+tQxUHo0rf+dOM9iw45xhZq8KBrkT7H2
         nn/CKvv0lZNJgIp70UO0TUubvSkUKuiXZzoPVmwqiMtSnU1AXJ9OiVcNJ2yNddSpM8ty
         fkRb3ASPPbIeS85A7x/1NJOtEmBAn6l5i8JyEIa1xTpSRyE/sTul88HUoFg0svAZu/g6
         SGoDjwjFUvlz9mrdHoyLEFjAypzb1gAPIZ9jRf+fkmz7xkHL9ccH+x45O/TwWiUOHf3l
         NuxIS74qpzZe9vhyw6q8LTSmAb6hBh/i+90YsYKPaeDe621T7xENmM6iEFQwHPlo9oEh
         AgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821251; x=1797426051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5CKgZap+Qiv55/WSNAp/bd74koaGfhQFv2LYdSYHt8=;
        b=AW6/lc0mCDNvxcpey7LhJrflWqVeCDKGYD3bsuA7brluSTOmJyQKmbVoaXmnJQyWM9
         Wm4upiLUJNs/odgSwbct0M1z3csz6kTuP/WTXvtfFRcWiwNtWw5XoipfEDAE1ncCPXTO
         3x+tHjY0naNAZGjhj5Z9S8+BAx1GBfRuDNVcKtQt8AyrYzccVSYo5i/k8sAagNtyWNqV
         wHAd58Zl/j+VejsstiGUGI9FzZrAUnE1Q0yKFoQVkgjA/Pb9DVZfpg1F+CnNBBUrvshf
         wFZG5IlQWFIYwTIxghLJHFkLATF5oVPIXZb/6l0Z8l2Hik0O9whR506IfoisKLs2bMdm
         IxQg==
X-Forwarded-Encrypted: i=1; AL+hErFevLrmmqiLS4UCxFZR98bfWJNfnyzTE0QWNMC6pP559ucv8rXYS7jpJrQc4pDrwLvp8/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uG7e4DyiQ6F77bwV3RDEO4CmvflXdb2ze51A0RL/PsVFIKztI
	C5sbCTfoPL1rlbkZOVf3hVJO/G5PaG2mDDINp8XbX052pXNhohu5xA2S
X-Gm-Gg: AZFdTZepBrte8hF/SLPznYcTl2Wyb7UEA57pDcEj8RJXXZNk4o1nlfjQ3cu118+DLVI
	B+HVYV+fqG4BYvKetY0Ed2DzIxkPQO1R7weYfLO+lDDvQwWCwUdmspK2lQkFEZyEqJOAdWlpIis
	LzZjwJUB7jsTR0ujEYjeKj4e8oTXUXCUb+gnqWXdAWxNfXTgWIMs2mYpIPr+XhZ8GpqzWrHPbAk
	SXPS8lzzkCkHYFeRfuo2hzy3smai7QIk47IVpKgI0p7oc9+xzkQ41QNb/RKEE28xZxICCY03exl
	6WbD6XH0ru70nVqDFcFnjqrwAdjQKEQNJP4NsVrxUie5It42iG7jPdLo9+Kc8qPlM2UCGtmEfeQ
	sNARqcj+1TlyB/YrP7ICvX5FQrJWQ5AWuMUExcIKLqmKNj6JuJcvHcRRPj6Eac8JSHsxS2GD+q2
	0+r/JSxuH2392tK/xSDmxeB+msAu8KY8ZiqeVs/5zhEOWjIMIwHDn5FXWbjX8UcivWYyT6Ofa4v
	Ae44+QB8ii+teFRfBJKCxour2CwJKwwoKmPh01JD9OAgDK+1Tym9rMg3dPc6nbi0Mohalj7UPBs
	K1AJiXO/NZlV59ji2KvPjs3o/LJw4EcpEB+PnxgPUgYU40m3w+DecfDJEOnNqcXU7fVq6xUOYJT
	6
X-Received: by 2002:a05:600c:310b:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc0ed41087mr54425045e9.16.1796821250881;
        Wed, 09 Dec 2026 05:00:50 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm49550125e9.9.2026.12.09.05.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:50 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 2/2] tracepoint: Skip grace period snapshots for faultable tracepoints
Date: Wed,  9 Dec 2026 14:00:28 +0100
Message-ID: <20261209130030.110787-3-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209130030.110787-1-parri.andrea@gmail.com>
References: <20261209130030.110787-1-parri.andrea@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Before switching a static call to a single probe, tp_rcu_cond_sync()
waits for the RCU and tracepoint_srcu grace periods snapshotted by
tp_rcu_get_state(), under tracepoints_mutex.  Neither grace period
covers faultable tracepoint readers, whose static call is now switched
by tp_switch_work() after an RCU Tasks Trace grace period instead.  So
faultable tracepoints need neither the snapshots nor the waits.

Return early from tp_rcu_get_state() and tp_rcu_cond_sync() for
faultable tracepoints.

The snapshots are shared by all tracepoints, but each tracepoint takes
its own snapshot when its data changes and waits for the latest one
before switching, so the other tracepoints are still covered.  They also
no longer wait for snapshots taken for sys_enter or sys_exit.

Readers are unaffected.

The patch and the changelog were written with the help of an LLM.

Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
 kernel/tracepoint.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index 866b38f0d255c..d00d54571a6cc 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -44,20 +44,26 @@ EXPORT_SYMBOL_GPL(tracepoint_srcu);
 /* Protected by tracepoints_mutex */
 static struct tp_transition_snapshot tp_transition_snapshot[_NR_TP_TRANSITION_SYNC];
 
-static void tp_rcu_get_state(enum tp_transition_sync sync)
+static void tp_rcu_get_state(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints are switched by tp_switch_work() instead. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	/* Keep the latest get_state snapshot. */
 	snapshot->rcu = get_state_synchronize_rcu();
 	snapshot->srcu_gp = start_poll_synchronize_srcu(&tracepoint_srcu);
 	snapshot->ongoing = true;
 }
 
-static void tp_rcu_cond_sync(enum tp_transition_sync sync)
+static void tp_rcu_cond_sync(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints are switched by tp_switch_work() instead. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	if (!snapshot->ongoing)
 		return;
 	cond_synchronize_rcu(snapshot->rcu);
@@ -385,7 +391,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_1_0_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		/* Both iterator and static call handle NULL tp->funcs */
@@ -408,7 +414,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>1) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
@@ -456,7 +462,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_get_state(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_get_state(tp, TP_TRANSITION_SYNC_1_0_1);
 		break;
 	case TP_FUNC_1:		/* 2->1 */
 		rcu_assign_pointer(tp->funcs, tp_funcs);
@@ -468,8 +474,8 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * from calling the new function.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_N_2_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		break;
@@ -482,7 +488,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>2) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
-- 
2.53.0

