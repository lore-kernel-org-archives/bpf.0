Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333442;
	b=A9i8Iql+8pXwYoQ9koBkyPRwEdzMe8IM67BncwnDgmaEKUILg6K1us+FzHbGiLVv/OLk
	 /hd6+5lGTNn7KgEdFCDiRTwWECOAcK6J5jvPsAAPnkaRCFUtRGJEeX+Dx8t0qra4Q1wkW
	 LACMrxPqKayxOKOeih624E7G6p4BknTfZNpyHsUsAkVXF+BKPfxROZ3ZdaGhjCYDf9Btl
	 vqyAdpDjUUW/VM+alQAhzb/CBQn4Ca3lq+eQP2oBoTCTZmf5xIF8NlCXtjhtn4SBpdOMu
	 d2eGK78Vtp+7BH1zMMwILDI9dXQIBNTxom1EscVhM1LCYmwMEmQt9d+HQFjcMBHJzcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
	b=oLcg3za/ICVyrXhrC5nXM7q9K0zpIQxfA91e5vO95u1aYwSZ9+9emy2Oz1fTBWAQI4X4
	 8CtrCE4GrGJLkmffyVXsjbSFjVKg3E2BumGGVrzqOjSC0TFr7dnZ4WucJvsHDgLu90szq
	 Ie7awAz620PsJpEcmBlGDkMnr6fumtbES8PB+Iv32cPY8fGMAVqAOPxQBynHDdQg1Dh7x
	 rN06ykXgg5Kdzf8XM0muA9OV4mW+hj+vxiPx+PR+QiBRu+DQJ2s1/o1b8gxVGbD/s1Ebh
	 j2nQeB4DEj14nk4QchifeCndak5dfF3610CsNVe34Ola+Eq6KAF1cl1htuolELUn/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iErHcvhP;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA80606A31F
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iErHcvhP
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so5084381c88.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333440; x=1798938240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=iErHcvhPM4SubrH+1lr1d2y8j1bipXDkGNr6N+2m3NaGgOR/sOS86R0KFdAnvGeYY5
         TqdhD81WS2likCdHClx4BZ2dSZnhAvat6AO392spUZZSzF9iQH3JWJRwPzb5ZHyz+QuS
         gO6b5MCI+mY89a7M7XV5gHeeTK74HDTAOBwksIHhzUL1IrcKWRaV2ggzfIdl46LoMfYX
         mdB+6qhEhLxz13CRHvyBMp7FXSsYk+QBu7R4RflSGytiviegR35MR3y+QmbzztWx0l5h
         65zkhLyUpHqcFhWl4wI/BDOxPDEL4g4ZovvZQdXBPto6uQN/69iC0eIXaE9kMtr+HS3a
         SgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333440; x=1798938240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=P+PgJk07THPl7VlD7pXxr6FOOHxcbp04KLtQTNI0jBk6Djqm0kG6n6d8nxyMGLSymb
         SPEZrzBarxs32PCAqtPX2L4mLyJ2/MCPj2j6CbadqtTPxb2+XXMEgIk7aikMOdkxJbJd
         q9MPuJlkjEhVflfSlRZhG133CW+3q2ugar/eReBlpGjRjjrJVd5dtjjgprHOeGwgdyge
         aff30psadrF15X+hSFxqlFyCJ+7Lk8BCyM0Mp89lBNYsw1y2kSE+h1Up6OOboO//x63P
         oI5spwbcfTT6hcr6RUwKyQOPPqKf2xMOdwA9ao17iFb/zVQ3hfI/2gMTmMfC4LwQk8EC
         gq6w==
X-Forwarded-Encrypted: i=1; AL+hErHCSpZPAGsdDN7bx1deddvtUGmpN65O7BpsfMD9WwOAHsLlLOZeO/lrWGygfTj4xQqN2zY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPZ2fuWnFgO0ImMYym6aAPSa7XOGzOaGSF+DPy/gzZ43Amr9H9
	pSkprEcEA2VcQWb5PEp18hdXK1AZIeEd5CNHdYcp/Oyvav2YbxXFepx8
X-Gm-Gg: AZFdTZdH+4Kl1WjNPBrjsdGI/qVrRJKTsTlnCNlQaGiUy290K999nJB2eXmj2KOM3Be
	kM89KGIRpZdBx68oPWRNA0M1UzEropTg5N5wLRyILWdTqhj8fCKfhzYBberIY3ZdnmtcsVtp5we
	WegKSAoaRaA/UBQ/n0whoagN7NBiSp74GlD7dwsy1hN8+ydXlh+y3HfgtLxjgvNl38G7yi0awSB
	93R6hWt4h2DZGft2q1rVD/8ttaI6JYUNWKCtY8KR5VkkVabQb/COnDmAMMaZHuMveztVqe2gKWi
	6oCmVL4b58k/GDEqvJQinoJm2mIim56kg71f+uZ1MGH47NZzIN2hU5NP1d4hsCwgSJkrCtgYEcg
	DfmV0ppyIrcpOBVm273dgfzGDmNIoC5+KYkfcstpUWMhlnluFdHzWCEAt+liogPL3ZZ2dba5OjU
	PwRz7jsEZTAyAXCa/aqe6Km9AT/yj3TMOijKRIwOhWQOzpysr1R/DJcSqbTT5ZSLvYGko/C3DzN
	tcBpwfUTfAlm7jQzJqG3MA+cPcMYjIF9hpZI/Tp7At/sJoAL/2xb2twRCC4w0/QjDeKvozMg8Ke
	lAN+kctJU8+2twOH3wmUbgSM9WoNwVM0RtjMpzGeQK8P1ClQbro4UwYUURIzwZEsoSlFddy0aLi
	g9H+CFvrjyeqA5NhiFP0ghWcTcLA5VgLEAyNf
X-Received: by 2002:a05:7023:c9d4:20b0:1b7:fa6e:d8e8 with SMTP id a92af1059eb24-1c9ace2b73amr15066391c88.0.1798333440208;
        Sat, 26 Dec 2026 17:04:00 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:59 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall and fix a cgv_node stash error
Date: Sat, 26 Dec 2026 17:03:55 -0800
Message-ID: <20261227010357.231-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hello,

Patch 1 describes the sync wakeup stall in fcg_select_cpu() in a
comment instead of fixing it, following Tejun's reply to the same
change for scx_simple and scx_sdt [1]. Patch 2 frees the stashed
cgv_node on cgroup exit. Since commit a3a81d247651 ("bpf: Cancel
special fields on map value recycle"), flatcg otherwise stops with
"unexpected !NULL cgv_node stash" when a stash element is reused.

Changes in v2:
- 1/2: keep SCX_WAKE_SYNC and add a comment instead of clearing the
  flag. This also keeps the idle prev_cpu fast path of the sync branch
  in scx_select_cpu_dfl(), which v1 dropped without saying so, as the
  Sashiko review pointed out [3]. New subject; the Fixes tag and Tao's
  tags from v1 are dropped, since the patch no longer changes code.
- 2/2: no functional change. The commit message no longer says that the
  fcg_cgroup_init() change covers every reuse of a stash element, and it
  adds a faster reproducer: turning the cpu controller off and on, which
  Tao noted works while flatcg is loaded [2]. A comment in
  try_pick_next_cgroup() describes the race Tao pointed out there, which
  predates this patch. The number of mkdir/rmdir cycles until the error
  is corrected: it varies from run to run. Tao also confirmed that
  reproducer and the fix on v1.

v1: https://lore.kernel.org/r/20261216200145.99303-1-alizademhdi@gmail.com

[1] https://lore.kernel.org/r/623c31de3a0cb08bbb168a2a44009b9a@kernel.org
[2] https://lore.kernel.org/r/6385bf21-cc24-413a-86d5-217580ec8144@linux.dev
[3] https://lore.kernel.org/r/sashiko-outbox-273807@kernel.org

Mahdi Alizadeh (2):
  tools/sched_ext: scx_flatcg: Document the sync wakeup stall
  tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit

 tools/sched_ext/scx_flatcg.bpf.c | 44 +++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 7 deletions(-)

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
