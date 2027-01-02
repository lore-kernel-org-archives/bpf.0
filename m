Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854920;
	b=gqoKL9knDZJva0opnijojbHucV0z/iF8GAK79eXocal6rSveNLUGZK5kNxkO9CVB+UZT
	 G39PsvVZ44KIU3JaVeUxqIaziQGIKfv8SNYvwYnz/PIpx08eZrkz8fIl+5PpWqkvjgi4d
	 CXNjre2CmOJ5OqkC+WUWHfiYErU6+JGdr/IskE3s689R9abVNWL8bp0knNZQvp+yLuN1N
	 EBB6lY1P6+8uixL4hW3WRbK/uji53T4imNF2ho4ayTXsDN+FwOLEAuSdLv75/IFSpIkq/
	 LVT4hBqWfK4P/F8XR7bEptPObi5Rrmmo8IobN6Bv1+O3gu5tOZRXnXTNxQ1Mf0p7KXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Foo+Qg4lihEMf/lKmDruFz8zCwBsYV4hQsENo/q63UE=;
	b=F07WNKQKKHS6HeKwcIeWZj2abBxv6dmxh+alnah9G0kxwqgBtUZZGQQ002OdApaKGvV3
	 ZvSBoh29NDZ8ydxKvMwIRar4RmMpRq+zNcj7030M7B/4Tcs8RdtW5qEUHrvwZHGtnkQKE
	 VZ4wLdqFhCJQcWxqjVxhdX2CP1FCUYAAnmnmPBl3jUld934CW1K9Rkg/keT/Z3a/wf9bB
	 p2JpXJVfPABPXrFNXQADoBA0iub7HSaThgpQaE6JHISeUGpW4L8Pl3mQJ0f4BwtHpFHJj
	 uulqNYpbmon7fyGmUnoDVvMbHx69jqUW4cGyFlKyOylX/SRmDfJH1/fF8/6YhC4mYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04avgCao;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D49B606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 01:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D49B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04avgCao
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f59ea0afa4so39881755ad.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 17:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854920; x=1799459720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Foo+Qg4lihEMf/lKmDruFz8zCwBsYV4hQsENo/q63UE=;
        b=04avgCaoVwRJqzK8JkqWK+/ehX2Ma3IyT1XpCWddiYvXI1Eu0yxaOgb8xVBZm24mdB
         0i42LaePGvXaVU2J2PadSBuNP2cu/Uhp1TsdrOknC01ZhxTDbxSCfm1d/vhznF4xOhzo
         5fib1xPhyevlLAeBrZN3Ndfox6WxqUQlXHJ5KRNgMrnEzsZlMBQBvZdzrwBFMfqDogP6
         m6LDghINdmFyuMYAYxOyshUpV3zl00vvDTjN6L99kwEsCsk7nEgpXDrvaEROsETVB3A3
         tUBQbbbTSCHTaQKzw9EdkSVbFPzyTOndV8ZKtC2BtE1KPRXKIR4YLMBtmJiAnQyFObMx
         NOfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854920; x=1799459720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Foo+Qg4lihEMf/lKmDruFz8zCwBsYV4hQsENo/q63UE=;
        b=n0wvs/4F1DTZ5p27VHrex4c1MXup2M8zSwxruTDkvIFS+uaCCeyifnpvs6Z7+mDZKh
         5bgpUDfgOJY+tUYXAspzDIu0keEs/6hejI/HwftxHG8RxbH6k2/P7rOWOCRTwfnrJKZr
         av5NMzsHt/8NdwOMJ5CxqtQYxVnQGW4HZnQG8RAkoBi6pxWUHRgrOTW3tUK9tPJkDMpW
         yGdWVS22TLVedR0QoM13gQsv2d19LkouaR0Sax5B7uHA3rpv3fZ8fkAjNuCJ4qEs1nO6
         b8+HUskmgUqOkMY1FdMTs0yPjDapVUD5TyUQBGomrth1y2ejIee9gqdHD13uC9W/MC9k
         cfcg==
X-Gm-Message-State: AB4q+uHBe19anbnqfDN8PbVJYTkbTzeYIa5xroZi/vxmt8RyJ8mTSFb6
	ezYMR1roi57YIho5oNlbzxWmrJc6uFciHkFKyoyz3I6+EjBZ/3u0ohE8t2u8qoBw0A938A==
X-Gm-Gg: AZFdTZdKFmjXshV7KpPK6+Q1VwQ5dPzZEKdE5QrWJbppHzbVSiYlxJd9ZyC9db1K46o
	ZTPsX+CjODyAIPd5SCd99qJ43myYX/wHr39IVp2TbdBqXJ0se/1/Z8YW0IxBV+NIMA5Bug+4PLr
	23f0nGp+v+WbhDveXtufnFW74tdGiny9mpdRxIm5pLytw0xMunqCBSBtFTSF2YjnwC89F72ruZK
	wDCzpQp+6qTvksgWZjNRzkx4YRdmupelF0uWKByv2ViqNW9hIfv5yITIPr8/0TVcss6aeXJCaM5
	KfkPnZUmpmA1xFpPVC/TN62pFZhkHJJA+TND7irMP4lMXwpwx2UcVgMPpXjx8cgwMexpZrRNgJL
	I2K+s4wTXSrN170N/FjVtT+DWiqCdy3Z5aDjZBPZcg56zBRv2d6dVeeEMZMcVYayNAlp3/6Kgbo
	eT2Z9dKWavwvakw6ihWN0zNfhp1sUlV9tBgqBplMADUJ8VeETpSHy43IftnrSqgw0XRY2/K9AIV
	D4QM9ezM+5I12xBkQz+3qleHON79pnglMFwnXnVS2dX46CbywS0FnqUltsFbdX7HFIigWfNM/UN
	FjNKPgy4bNyzt63g0UmXKSqRfJFN/M0seiP1mtKUAPkR7iiGK3abBXLgzNw=
X-Received: by 2002:a17:902:cf42:b0:2f5:7ba1:2b15 with SMTP id d9443c01a7336-2f772386f2bmr276772735ad.56.1798854919661;
        Fri, 01 Jan 2027 17:55:19 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:19 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 1/3] bpf: Keep the proof that a loop ends in later passes
Date: Sat,  2 Jan 2027 09:54:59 +0800
Message-ID: <20270102015502.4111122-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102015502.4111122-1-ewilde1311@gmail.com>
References: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

A pass without errors can raise a requirement, e.g. the size of the
context. The verifier then partitions more and runs another pass. That
pass can lower the requirement and lose the trip count of a loop,
because flow_prune_peeled() prunes a peeled trip for the price of
may_goto. This is not an error, so the later pass is the result.

  first pass    loop has a trip count     requires 208 bytes
  next passes   loop gets may_goto        requires 104 bytes

The loop ends, but the program is cancelled if it runs for longer than
about 250 ms. A syscall program returns -ECANCELED in the middle of its
work. On v7.4 it runs to its end.

A pass without errors is a complete proof. If a loop needs no may_goto in
it, each entry to the loop takes a limited number of trips. That is true
for the program, and a later pass doesn't have to show it again. Mark
such loops, and don't add may_goto to them later.

This is safe for these reasons:

- The pass shows it without the other loops. If one entry could take
  trips forever, its path would be pruned to an earlier trip again and
  again. Each time flow_check_trip_counts() looks at the trip index, and
  its upper bound is never below the real number of trips. So at some
  point the loop would need may_goto. An inner loop that doesn't end is
  not marked and gets its own may_goto.

- may_goto of another loop doesn't change that. It ends the frame since
  commit 45b176498507 ("bpf: Let a may_goto that the verifier adds go to
  its landing pad only"). The code after the loop doesn't run with a
  state that the first pass didn't see.

- The trip index can start again only in a loop that needs may_goto or
  is rt_bounded. Neither is marked.

If the first pass without errors already adds may_goto to a loop, this
patch doesn't change that.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 09c84023b0b4 ("bpf: Verify in passes")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 include/linux/bpf_verifier.h |  2 ++
 kernel/bpf/flow.c            | 22 +++++++++++++++++++++-
 kernel/bpf/verifier.c        |  5 ++++-
 3 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e0c0..b28bc97aa317 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1241,6 +1241,7 @@ struct bpf_loop {
 	/* to peel all trips, estimated from a partition that was over its budget */
 	u64 full_peel_cost;
 	u16 tried;		/* bits of PARTITION_*, with this budget */
+	bool proven_to_end;	/* see bpf_flow_note_proven_loops() */
 	bool partitioned;	/* the last partition was for this loop */
 	bool peeled_joined;	/* at the start of a peeled trip, against the join rule */
 	bool changed;		/* see flow_forget_loop() */
@@ -2456,6 +2457,7 @@ int bpf_flow_deliver(struct bpf_verifier_env *env, struct bpf_verifier_state *st
 		     int insn_idx, int prev_insn_idx, bool again);
 int bpf_flow_next(struct bpf_verifier_env *env, int *prev_insn_idx, u64 *log_pos, u64 *diag_pos);
 void bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop);
+void bpf_flow_note_proven_loops(struct bpf_verifier_env *env);
 int bpf_flow_call(struct bpf_verifier_env *env, struct bpf_verifier_state *caller,
 		  struct bpf_verifier_state *entry, int subprog, int call_idx);
 int bpf_flow_exit(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int exit_idx);
diff --git a/kernel/bpf/flow.c b/kernel/bpf/flow.c
index 4ccd5386805c..1d2bc6097dd1 100644
--- a/kernel/bpf/flow.c
+++ b/kernel/bpf/flow.c
@@ -360,7 +360,7 @@ bool bpf_flow_loops_lost_bound(struct bpf_verifier_env *env)
  */
 void bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop)
 {
-	if (loop->rt_bounded)
+	if (loop->rt_bounded || loop->proven_to_end)
 		return;
 	loop->no_first_trips_guess = true;
 	if (!loop->this_pass.needs_guard && (env->log.level & BPF_LOG_LEVEL2))
@@ -369,6 +369,26 @@ void bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop)
 	env->guards_late |= loop->this_pass.no_guard_edges;
 }
 
+/*
+ * The pass has no error. If a loop needs no may_goto, each entry to it takes a limited number of
+ * trips. That is true for the program, so the loop needs no may_goto in a later pass that can't
+ * show it, see bpf_partition_for_pessimized().
+ * What stops a loop with 'rt_bounded' is checked in each pass.
+ */
+void bpf_flow_note_proven_loops(struct bpf_verifier_env *env)
+{
+	struct bpf_loop *loop;
+	int h;
+
+	bpf_for_each_pass_insn(env, h) {
+		loop = env->insn_aux_data[h].loop;
+		if (loop && loop->header == h && loop->kind == BPF_LOOP_JUMPS &&
+		    env->insn_aux_data[h].seen && !loop->rt_bounded &&
+		    !loop->this_pass.needs_guard)
+			loop->proven_to_end = true;
+	}
+}
+
 /* This pass peels more trips. What the last pass found about @loop can be wrong. */
 static void flow_forget_loop(struct bpf_verifier_env *env, struct bpf_loop *loop)
 {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..4bbc1219ad54 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -25498,8 +25498,11 @@ static int do_check_all(struct bpf_verifier_env *env)
 			if (!replayed && !env->for_log && bpf_partition_for_pessimized(env) > 0) {
 				env->max_cost = min(env->max_cost, env->cost + BPF_MIN_BUDGET);
 				good_pass = save_snapshot(env, good_pass);
-				if (good_pass)
+				if (good_pass) {
+					if (!offload)
+						bpf_flow_note_proven_loops(env);
 					continue;
+				}
 			}
 			if (!offload || replay) {
 				err = 0;
-- 
2.53.0

