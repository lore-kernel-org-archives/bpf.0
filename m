Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047418;
	b=iZki8xaXcwf8bUNEeQRp3IpOFXm0Oo+ND94n8uZU5R79v003h1qm3KNcbMoD7eXdX0WF
	 8gx/4fBlz8zcNdudeaLgZZd0Xa1wcaPoU+sPvZaGH3I+y2az4Zrl8T8yxfgN/kwXQpp0W
	 1J9vt8JPgybOu9BUOMZtcuUpo7hGBEvyB0mGJoPCVZ5CiHfCZnLkQVlUFAWKNcnq6JQPF
	 veHj5SgtXyf4wm3JYPHixebDMX94RdqZtNndyjqETiujlObUJ0/4HeBXc2EmV5KcLDGLQ
	 p5+GvDrlJxQzcbVLO0x9AvNQP71+pL8MYWQ19dxHW/kflCPej8iUP2HA4CoxBTkal3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uar+UHaTHaj11c3lmIlyW7V8klQO9Kb9Kbsj8umD8VU=;
	b=drGwQqw4jBamncHZH9nUiC8f6OxWmO6mQi71nU+aW8juNjWMgUQIzaEzmfYJBmk+o6eX
	 NuNohbFs4M/4y8yAEEdATjB0eLwDo1Vo9eine430c8w3fzQz28EahLv4lwcKw0uzxlfn9
	 gs9qgGr9HT1glZrsuRhjdpl19CjMyeN7gXoEyodq/uwNhnZm81UD3ub1BtgWYUbjiQbhU
	 Zkg8yVtmyS7x9jxKBK+PVsr3B+VP2Zt1sxEtkXE70U0qoKYbWQp4Hx98G9iwmq+4n8QiG
	 wSOWpfxvxYNcKF95QFAnB/NHGMPI2uT0BenPnsRSrPxHkU4iuUo1yAFvyOU15M188oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVefHC1x;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90B4606A32E
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 14:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90B4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVefHC1x
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c477so88582295ad.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 06:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047417; x=1796652217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uar+UHaTHaj11c3lmIlyW7V8klQO9Kb9Kbsj8umD8VU=;
        b=tVefHC1xzsQVMsEhyn9JP7/TjMf0YzbWmR+C4pDioPFFt9N425x92HAbG90yaF66l6
         ePYTKQ5zkcGEgPaQ35s93YiS/M0Vjv3SrA/eVup3sYp0FLseh3nwUUd7UbWETJ/co259
         d10lzgUt0+iUG+KIit/+hHmAHyaPiNa1S46YMB1dQhouT8bSWWmA9FG7KGHx8fnl3yIM
         1Pp0wBFIlpSuSkwXkPN/gXd2GC+KhfAaFpboZ5FAatGhlL9BU0QQguEpbrJQTYFfJl5u
         9LhbRRlWBtkV6wQ9szP+QzQmK7RwwE1FU/7FuDEUrOxKkfhn9WxuI4bP4TzRLqkLLCBd
         WIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047417; x=1796652217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uar+UHaTHaj11c3lmIlyW7V8klQO9Kb9Kbsj8umD8VU=;
        b=PIzKyYHUExYPkIV8mXUsmZANyFvcXOGYM0JN5iE9LdImIJAN0Yr+f3Ic2gpUOZkErZ
         fth/WqMkY0BGby9o/paiW5HrN7iIAgSD+nqtOOiXNp+rW/OHfAO6IJnoa08Pjxxkq3Yo
         jQRTmYFvyLucs4zm7c9agHC+zOLS6JKuw1HHT3QFAJL48Aj6zocj3MLEuDNYr4ZYVfOA
         tZ7NJXmcIy1lBIXwxWBXdkdG382ohFa1vw9ExWUaXzFwNk4Wpp82uxSxt+naieTYJ2xi
         4hGmfXtMbGrqEmDKOUS/MSByETPrTAQ5GRkUMpd9so6lAS66PZiLz2T6FsiUC79193em
         Tq9Q==
X-Gm-Message-State: APuU4Z9f5DHf2JYo7v4p4UvK5pPgu455mdoNozU4MO/QvW1/Mm+GPSFt
	buuRcU+EwTy7NGdy1kQjzdIpSILS8gf6gAF+KphYC9XavMk5NEPY93JJ
X-Gm-Gg: AZFdTZfdq/WdG32ns+S4kln56/t6LDF288fSQv6aRFvcKRzvNdJvOSqQCwh3yshZJ7j
	2gMeMzatqvlMW/9Q8b8+6vLiJFdkvs1LEraAp5uZevsUV/wvj5s+N9Ip8LDYfptZmA3BzxGuJxr
	JkIqdGClhbU3RHrBYtlGgDOO7BxB75CGZe7vrmlTbNy3tN70s/Tkl/sekBrEVJ5Zn47nq6WJf/6
	4+omF8zWkTrTnIrxG0/9tzUMNvdGttjyTc+xTDkZqX+44J1GZAYfEmOf0kDL1EUIoCLitQJs467
	5lmvO/BA+HhulQ7iUD01NInv3wJVNdfe9pRuLtpi5zCF2WXHU5SQ4vGJrhzaSBoQBk8r5WZNsAf
	9SPkgTYqC19a25AaiOY/n/O2KuMH6110Y7nRSYzSd1VI3okoKO0nqWfeUi1diXII1WiCqVY380o
	Yw5XPPqaYtZ1EThdIzinoTihI2ChR8HRYN0nex9zkXEKPl93QhU/p3/xiVqobWzy43J+y6T6dUK
	6w0bZ4Cifb+pKGEpqKcLdWF6cLJHb296EjhUrEw0dPU2GeKbgo1KU3A201MICOXJRDDTfi1XEiL
	5jDao3J2BH55c4zJA0ZxnnLmfzpiYXyTp7etBk6xvKe1wP2z+T1zL/jqqZHkAZNy/yCbpN8=
X-Received: by 2002:a17:903:240e:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f03f14102emr343148485ad.31.1796047416697;
        Mon, 30 Nov 2026 06:03:36 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm29477605ad.30.2026.11.30.06.03.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 06:03:36 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: ast@kernel.org,
	andrii@kernel.org
Cc: bpf@vger.kernel.org
Subject: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys before folding
Date: Mon, 30 Nov 2026 22:03:32 +0800
Message-ID: <20261130140332.80373-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

rhtab_hashfn_long() folds the two halves of the key together and only
then XORs in the seed:

	return (u32)(k ^ (k >> 32)) ^ seed;

Two keys that fold to the same value therefore collide under every seed,
so rhashtable's defence against long chains, a rehash with a new seed,
can't separate them. Keys with equal halves all hash to the seed itself;
bpf_get_current_pid_tgid() of a single-threaded task is such a key.

Inserting 20000 keys of the form (i << 32 | i) into a
BPF_MAP_TYPE_RHASH map with max_entries 40000 on arm64:

  random   n=20000 insert 0.285s lookup 0.154s (7.7 us/lookup) insert failures 0
  collide  n=20000 insert 3.896s lookup 2.460s (123.0 us/lookup) insert failures 18447 [Device or resource busy x18447]

Almost all inserts fail with -EBUSY once the chain is too long and the
rehash doesn't help, and lookups of the keys that did go in degrade to a
linear scan of one bucket.

Use jhash_2words(), as htab_map_hash() does for 8-byte keys, so that the
seed affects every bit of the result.

Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hashtable")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 kernel/bpf/hashtab.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index a2d0bfd4c3ec..6cdd8e1dc2bd 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3029,7 +3029,7 @@ static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed
 {
 	u64 k = *(const unsigned long *)data;
 
-	return (u32)(k ^ (k >> 32)) ^ seed;
+	return jhash_2words((u32)k, (u32)(k >> 32), seed);
 }
 
 static const struct rhashtable_params rhtab_params_long = {
-- 
2.43.7

