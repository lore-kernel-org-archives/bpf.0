Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994650;
	b=g9gMkqUgZR5CRtLyl5AF5CWEIUbxE3T077RKKvC0c4KTNqnDGWy6lvlG1k0k3KfGjuuS
	 Wjs1WwhSyGqh9/rR5BP5kmL8nfwQPhVAStsPoLWrAvF34P0XljJsuUaZLpT4cipIRmBrk
	 uHD+UI5XqFl9+KUJTyb/boNjZAbRWr3mkWesbH//Xg7rcdXeoeKBtt9E69450SJTNdu5q
	 7/hUD+fPAhCjYxQ2UrC3gn4MDSMfDsmtRcaxjyna6JwFmRcOtTu+ITkbFTyZnnSl2UOnV
	 zvepKd5GlkQJUu4995gmSXKtVSgQnj4WQhYAVI5TtdYxpWBCUS1KXuKwJvN1VMBDMEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MWO7ocRW42nT+FIH6/NnquY5r8RIxu3mGcJXd2ZO+os=;
	b=eDwQL8j35jZ9ImS9NDesd+ETllPPMeGWFXo8o6G9unWjVhcekf4HC8AtG6rcuyX7OTPk
	 UYBITLi7MZnPcylN9JFk2C04Xr+fI6/Vg6yWrCIKSsk44dzAzzTqa+Pcxu1h+XEe7t+9S
	 nQM/jC2Zf8FXJVrV9c1ubyFf54zEy9kM0YEOR1NtugIEk/t7iGYkVZ4bYNh9WgrHZ9BVb
	 ofmcsEzm9Wufi9MK9J3x94ZYWRQ/2WDGDwunocdr6dMBzcmv5TZ+1CXB/aicD+gQgDmCz
	 GPnib7JepHVFSUMI1hlJg61PjD7KIhzPfRfHkTeM2hN9OLfU6iCjKQsgiC/92iOT1yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2nitRyY;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6527606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 02:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6527606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2nitRyY
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso672617a91.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994649; x=1798599449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MWO7ocRW42nT+FIH6/NnquY5r8RIxu3mGcJXd2ZO+os=;
        b=U2nitRyYXxFDKHc4LuD0NDPOL77irag7Mnp/7mqKypNyD3rhfvFC00iOI8x+6QGFMJ
         GOb+BwxF/44EdWepQGibyVgKFptvuwTU3l0K8eVbwIUvI00ja8eluTQMuX0hnCEsHGMd
         Xy+gIPmp9GFkq2Y1561r9o3gpqEumiKFHZ4wdB2dmIEKYZqM/gnwIGZIKf24h/GlfIWb
         CAHlVhrzKarCbRhych1OoXkyOOXK65vj/al2vzLO9eYmJJBUpsKmtDPOLGstjqlOvxS1
         HVrFFjGxnRrAbcxFbjksy9Wx7AcdyMw5oxrBcW5pXwucXpJE/jCYkM2RnH6/eJ1NOJwr
         b+IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994649; x=1798599449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWO7ocRW42nT+FIH6/NnquY5r8RIxu3mGcJXd2ZO+os=;
        b=U1e7e9cqc7Jg1WllzYNBotbGWiQLFQGwfhUfrGk/z9djKIqK8rpjAmZCNuVKiRCKzl
         SrH0gGxoas4Iry2I6dOGFz/FK8utNi9qa30GWP3IjiyxQD89mKzeuFWhfFbf1GNRU4to
         P7hUBLZ9AczlQq3yNC9l+rTx1Ctxpee3LYKiSnyb22jOPWNHYWh153DuHbtk3+uBsb1x
         THJO9CLUSx1rTSPivAAHzP06KjJ6M8VUVFInYTHWEzwQL/Fm9hmcKdZkWi8gP2Rsg7N/
         c6A2YrcdCKsAz6B+nFpoBRkAiCh1ohl8qscBULFW8oZzps8deeMXZ3R22ygqSw3imgcX
         q67g==
X-Gm-Message-State: AB4q+uE+mq3ME7WeUn4zqMhFGlt2GmT1X5hUGOCTc1WjMnUiowXEQsNk
	sGrJeHytViyhPnNMg8iQF+EjwWzGvcoYx9eYdGAk0aioXjUDIjxJhjtVdK0lcg==
X-Gm-Gg: AZFdTZcw80A2QCAD6WTGqF6AuaznlFjS1dffb/bY+5UZlks7YMGYP8eWg185U7PqgWq
	vrn4OGlR0f8WYcdBnt6npf2FCFyUT/mEHQxZvMpdi3KVnu12ZbOP9L6ON2cmhRwjAdLMoZ7T/8v
	BGNqPYdcIjveriOJB7Qme7wkI5tQSJ1EXGP9IWOsveuIv9KDI5ZON7bCE/VPxU3DwAOmfP063JJ
	4P2Vg3DUCKQ9dcT4/fgmntVoD0ZsJSL1wfRuHqzvswT/Tz9wJ9tzcchPBYbMc/irjU31tAwN0lA
	uOi4QL9Z6ewvBjVfbWe5sPSF6zdxg4yncc0PNGvfTf5wswBcLfZlWNRv/5TTUQCi2gJ+1kIdIWr
	JluODqiHgyiS7M0VZ7ZyxW6hgDyT0yMi+LgiyUYdtRnmx8JRQLeAlDlywZOaZ/CcFM0z0EYwxez
	YPwcsFQMocShyMFZse+JBkYUt0mzvi/J3VIvPlnzwEAj2Qv8oib82EUyhJH9G2VflKCa8SKiC+m
	qONEcym9+qDOh30j9UMpWEx0cQnLpdH6SeREfHpGj3ZNxTYslCsXvt0pfB0vYSd40TtXqFMpQ1G
	euWNTw5NG9/9basNQc82PtIxc41Q6NHifjJuAi+Gir7C9sCLhKHrHf3JmKk3JzYEt7t5U71g1NY
	7XECYc3NLj/u56GEr3S/uey1q0F+Bi2BDxWAaClHXDDR/T+WJBXFWHlZTW69AI4Q/wXdhnAIWYW
	arS4e+53TdfVGMelw+7Es=
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr3691790a91.43.1797994648675;
        Tue, 22 Dec 2026 18:57:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm14739037a91.14.2026.12.22.18.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:57:28 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf] bpf: Mark btrfs and vmscan tracepoint arguments as nullable
Date: Wed, 23 Dec 2026 02:57:25 +0000
Message-ID: <20261223025725.4158324-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Alexei Starovoitov <ast@kernel.org>

These tracepoints can pass NULL, but are not in raw_tp_null_args[]:

  tracepoint                      argument     NULL
  btrfs_log_new_name_enter        old_dir      new name is a hard link
  btrfs_log_new_name_exit         old_dir      new name is a hard link
  btrfs_prelim_ref_insert         newref       always
  prepare_allocation_zoned        block_group  no block group is picked
  mm_vmscan_direct_reclaim_begin  memcg        always
  mm_vmscan_direct_reclaim_end    memcg        always
  mm_vmscan_node_reclaim_end      memcg        always
  mm_shrink_slab_start            memcg        memcg is disabled
  mm_shrink_slab_end              memcg        memcg is disabled

The verifier takes the argument for a trusted pointer that is never NULL,
and a load through it in a tp_btf program oopses. A NULL check in the
program doesn't help, since the verifier can remove it as dead code.

Mark these arguments PTR_MAYBE_NULL. The verifier now keeps the check and
rejects a program that dereferences the argument without it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 kernel/bpf/btf.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index c6fc32a8c565..6bac41705afd 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7341,6 +7341,11 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "afs_make_fs_call2", 0x10 },
 	{ "afs_protocol_error", 0x1 },
 	{ "afs_flock_ev", 0x10 },
+	/* btrfs */
+	{ "btrfs_log_new_name_enter", 0x100 },
+	{ "btrfs_log_new_name_exit", 0x100 },
+	{ "btrfs_prelim_ref_insert", 0x100 },
+	{ "prepare_allocation_zoned", 0x100 },
 	/* cachefiles */
 	{ "cachefiles_lookup", 0x1 | 0x200 },
 	{ "cachefiles_unlink", 0x1 },
@@ -7410,6 +7415,12 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "tegra_dma_tx_status", 0x100 },
 	/* timer_migration */
 	{ "tmigr_update_events", 0x1 },
+	/* vmscan */
+	{ "mm_vmscan_direct_reclaim_begin", 0x10 },
+	{ "mm_vmscan_direct_reclaim_end", 0x10 },
+	{ "mm_vmscan_node_reclaim_end", 0x10 },
+	{ "mm_shrink_slab_start", 0x10000000 },
+	{ "mm_shrink_slab_end", 0x1000000 },
 	/* writeback, from writeback_folio_template event class */
 	{ "writeback_dirty_folio", 0x10 },
 	{ "folio_wait_writeback", 0x10 },

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
