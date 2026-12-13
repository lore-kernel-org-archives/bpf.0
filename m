Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196430;
	b=TX3cAGu0pwOAVj1iCC4Ird3XkD63heGB1xE51Hb53H6qx/TEH9l8TC9a2dZkF6g5zK3B
	 Ux7PfvwgLvXGXdAaHvJjgbjjx6qYF+vkl5bFsjPvJrC0i4FdsjQUh2Gpe4RIRGta/tTxI
	 wrwW4tOb5KwADICKE6RmEAvVUrYsA+uOTHVHZJ5ZIP38HJI/Emu3XruE/RqBnml6eb/t6
	 WKTIi4dETa+IPewo1/M4XwhUhP3MiSSd/34SpOO/r3HfQv1Z25UHPCgvcp4Rrac+L5EWJ
	 rK9Z7B967fQuoVZcM99jueeHtQ8JGO5EqcYsQMWdNW9em9CcbArCVZq9XpQpv07fE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
	b=QXLe1Y+VxONFvwI0vcZoq5L69b96BAcjcFfmfOml1xX0/X0l771CNZ+c7o3QZycOsvby
	 27uUS4l4MHP95l9d+qOwE1T4n2ALbCZxPq1YLedGNHYpyoBsdoFUb7XqzQ9wW4GnsboxJ
	 GtxUk/cRUQZnIYxAqmdKb/ILt3KvDbMZVhIHx6ORzOwq8h68vkFymSXr20KPSJm77owo5
	 WMTclxkZVO80l7WvB/SMod9epmx1TWhWUJyc321xyHT6cM3Cuv5TOayAl3WOFHpNZi/Pr
	 pjOw6c9utAwM1I7gOR9dFjUcn7mE0vhK2ikjD7Vgu4VvIOrJlV1ChVKx/2F7u9bY1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OvEITb2r;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD7E606A331
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD7E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OvEITb2r
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso14509185e9.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196428; x=1797801228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
        b=OvEITb2rJj2LM8X0+u1Irdxt2Oy8jJ7GhDQYhUwKmgarbrZCAnZRQRGK+xSOZ04Y5j
         Q3dL8fTPSORmQHgsNrp/FUs6g9S2Dej1q7nKFHsV4Yc+LnICu/ciPcaLWPZRA7JpYDaS
         8RUOV7yQqrHKg03u+EujEArZbYO4Hm6DYy5DULdnsoxNgIxX1oLoJW/sb6t++89SbnKU
         KO7q/L92aree2yZH2umgVzNro5cGGDG3e74q9w1Y4sastKfTvE6BYCz/poQYhGs1DYwa
         DBa00oehsRF1Ly4qlE0USsTRYuHpA/PkyAap8QpQmdGRiZo/HK8CNB9mmUC86DbPsptJ
         G3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196428; x=1797801228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
        b=dj1BTPwkNma942LE5/Vth0R+JBZDsS4etR5rU3eA8gxY1u2hG51tkuFWzug/9bAtCj
         zFO0RILQlvyMj7+aamV11+0bOVcozv/JAdjjrMK21MdPvV3GxjSOm+bAr4VoCe89qd3b
         PkvAjI91rxHLqlkLySSd8ioLk/dzp8C1JznZsSw6GhpJJue1BprpA+W7GTl78yrkFhuP
         iTYil+rD6v4TuteuwAtOQj7gp8MTDicpOymDO3APV6+S3Wf/5aR+LNi8kozIc0w2amzR
         qC/j9toCFgaEVzJ807ndb4GrM0gOxDT3YglDJInHEwNLV3DihOKX5iGc0VHwbq0uMTtx
         Kg9A==
X-Gm-Message-State: APuU4Z8uBD30eTJbM2omhCFBIM0tJptixysLKm+MrLSw20dnZ5p9TkXU
	hVOhhy2/yBYJpSqu58jRIdJH/zAz/e/jGlZ71DAAF/ntaEMNAr8rPxuUBIe2nHhb1ejNy0Dmf4+
	tIzMsnOg=
X-Gm-Gg: AZFdTZd3Us0oLQHkfehPYy0BdtpN+cObWAheSNWDGlStDrOjvPXx8IzI6Gbi5D6D88S
	k6gye8VAwLTFoqd++XdXMAGUELn3BNz4OYLpsu9ANiVvazRoYc9KXyS0YdBCXRVwqgd+wNppGoi
	saozvZm7CNNhpdOSP+1TUxk/3NUvZqn2fHaCnRJOqrGBJ0FpQJhXOJFo6IgX+KkIKosu3ex8D2H
	h9NO0A+F/7uuDohdgp23rPP+3NLAZvySq2ZEuUGzcZ+V3Q8kX5wizAYNR6jcR2xvLsRwZIYMNb3
	MuuptLoKPHCcHXB5qZZVU+t55Ueb89TEQ3BbB/5tdAfZj5iQHippBdBZjxvFLXCKykK0BC1fiRB
	UN9MZ+t+R+cyJc5DNICWRZ3rM+NYJ4Jg8HNTpsPqvdxTG2xZUASiV7lEoSOycRSM5V1tn8tQ3/O
	KTSUWCQzdQwg1gamBRyf92o5M2Eyf5tbYo3JzDC3fNMLeF3iROV6AX3bBhyjdEFlYsVS4ZZFTzF
	oIr06g93iwwDi+I8fTG+KHZ1sBZncdleASI6K3w7XLrXUiXgxJR1QDOXrLeSas1gnu8d2ENanfm
	6F9QgjMVMKRz48WvB0sunbSHWsSkqqHs1nc/3sLhOK3qzzBEzLX+iHELCZMSt9H+RqTZ87Fgow=
	=
X-Received: by 2002:a05:600c:1391:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8327c610mr12900135e9.9.1797196427316;
        Sun, 13 Dec 2026 13:13:47 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a496beesm218571195e9.9.2026.12.13.13.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:46 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 03/12] bpf: skip unload events for programs that were never published
Date: Sun, 13 Dec 2026 23:13:25 +0200
Message-ID: <20261213211334.3483437-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Programs created inside the kernel without going through BPF_PROG_LOAD
never get an ID and never emit a PERF_BPF_EVENT_PROG_LOAD record or a
load audit message. Releasing one through bpf_prog_put() still emits an
unload record with ID zero.

This is needed for XDP multi links, which install an internal wrapper
program in drivers that hold and release it with bpf_prog_put(), so
every chain teardown would log a bogus "prog-id=0 op=UNLOAD" audit
record and unregister a perf ksymbol for the wrapper's runner.

Only emit the unload notifications for programs that have an ID. This
lets a kernel-created program be refcounted by drivers like any other
program without producing unmatched unload events.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - No Fixes: tag for commit 69fd337a975c ("bpf: per-cgroup lsm
   flavor"). The ID-less cgroup LSM shim gets the same benefit, but
   this is deliberately not tagged as a fix.
---
 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..0ffed7345e68 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2521,8 +2521,10 @@ static void bpf_prog_put_deferred(struct work_struct *work)
 
 	aux = container_of(work, struct bpf_prog_aux, work);
 	prog = aux->prog;
-	perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
-	bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	if (prog->aux->id) {
+		perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
+		bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	}
 	bpf_prog_free_id(prog);
 	__bpf_prog_put_noref(prog, true);
 }
-- 
2.47.3

