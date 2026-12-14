Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252761;
	b=qqjdUz6CC55eIUsBFDhv4NtPKT217p0hz7hVrWA5fV+1elFh5vcSvSmVe8UGvAJP2Kl8
	 yA+Qfon57srIvXDNnnXbk2Fhm6pbIzKKxKCTraDcwoiUJ6uORfLXBADTlhrSqus3uNkh9
	 I3KENUi3CuAQYBYasV95Aqw6Ktfy+DItkFs8Reo3Svsc6X11Gny/SXYbQLsY993MFALsx
	 Wd/QSZMqU8vqZHC8jRnQOD5/8RR/rJLUvDQ9AeNkqWEXUtN6gH0oGEOZGVK+lf8948a9y
	 w0IQXqsEe9bo/6UT5nF5crOfhv9J0BJNbg6jclev2XKath6P0kIjEvW49koUpgdfl/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
	b=v/yB4ZkwSdiR1zcvrwgEyWNELuU8Ce+1AEjWOgLN7SDnWg72jiFaHeHhe5LJwNI4FeKK
	 o82jIM5r8nSin6DdHy4kP3g6EVmo+ceZQAbMEys8PeK8gNfUb3+HS0ZluUEcZuoHX5y9s
	 g3Y29P/z0Yc6lcQyLL4B0wGlpvU2r83Js0RVSSyHEd+6jpUFzh0lgCh23hrEfhWuqHKsg
	 kx/OvwjH68wNo98rBJ62GCupwQftNnf3oaHom4XynBXH9Jwy6CDocfAQy7tEV80wyboxS
	 fPc07rvTJgA7iocLJkNQw12IyChH10qo1/M2AlCPs8w6A0V74gfRYAqvTrAwuUh/Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0D1606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 12:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso1587222a91.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 04:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252760; x=1797857560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=rnLv6JO2XaXEIPVDZtP/3UfukZUWsI3Z6eqfqkgvrX//mSzk4RfcKQMufH3suZF9Ky
         zSvtU6Ss3Lo221rabk0WpcpnI90v0Q21eKjWz6VbahLFjh6vTwBD1SRL84WPsVRZAKWH
         k0c9OpZYlcxXylaCMWw1V7pnN44sUWXaKRp4STDyeRrUvWXy6IVqj8a1zhmskHo4t7co
         9RLuCBLBwDa3DBj/dvcBtfp+lsV6A5M1+6t5IfA57WcxpY3uN5wS92FwJJWDgwiSSmUl
         juVgI4hNa3oT7P8d4S2GsS9+B7Byt+wdr5wVfsfDw51AzDrC6fiSGWVKuE9ZOWgueU9d
         17ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252760; x=1797857560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=0nER/RqUubja2mssDxreGy6+LjyDiG884u80w2AvyPKjo5+iqT7EF69Pn7X1fjyKhB
         Qn8ktum65OvOC/y90V/JzWu47lIz+lOMsEoaYJOq7qT9g2bPGqRjRPCc+kB1/kClV35e
         0L5KlWQlcnUqSsUBtA5p0BKM4FwwAbPWaKGDiFEy0ggnjxcTER6MnfKwPx0r46xZ47Fl
         lVE4QzdZ8xTHIUCACSVRTMselxtS5UQnCLfl/YXIpoe7DJVaAdqr88+IztH5EC2am4yu
         FhP2bk1zk2f+9Is3MObVAclyKacNBev3BDxMdkSc9vX9t+Km+aTD5QBuVnnpSTJb0S8r
         mmaA==
X-Forwarded-Encrypted: i=1; AL+hErHqSd7D0iCKXpi0YAkRCEwGFlF+F/qR0RYf4jXYHBKi5U3RaJSi5rn1zJRjNiXYXxjqvKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF75pVyB7fMf03dafJ5kJg+6DoNpRh8q2CYrEmgogAcG15ZIEPQ
	ew/Fn6OrjmJlhOchDqD8FtLccwYYGxkyMLFWC3UuZoS8/dVUO5teF378
X-Gm-Gg: AZFdTZcJSQ6r4M+LmdBrlhY+o/XsReSq2jk/XObt4Egb0lUO2KCVBCf86IB2yN7Y210
	qxFvXe+3ufgiejfqNZBTmqTHvVuLNkj3FfK3PkdBc+MfAU5zIXRadlFpM09cbMBdGpX750d2dYF
	vWVHK0Zb1PtPxTgJtRwuqQlueobl8RBXfeD/H8RhurWuasig/eCTavFEj8sN0fKwsCphhqI8CZD
	VEFT48mjGSO8CjEXxzgfYKlNmXS2jWARWRzuXAhGBDkxBkFLFWsyUlxPO48f+zQ89KSexqyJFmP
	zZRQqkOQ1AfX/C1xQDxflF1BufC0Uw73y23qZwZL4C3mHFjbrD6kxhvQtKoU+2pKpmH9JaNWz2n
	7t5ZSrmOIIo8RbrFD5DBB5EbNjDGCMqCnv/mXXL3ywo+DAtTcPdRjpHt5oSMtiZzIcQ75C0WoUo
	UXKTGz5kkXtoW+WpDuAoL+1eM6aoHdjBPjcIhPB3exCF0caKWNW8RrWymu3Qq/e7NCWZ1QblJSE
	qhyNLi6GzuCEIuwaMQn0iECwxl4LWNDk+f4meQce6FtAjkbMEZdYeCKMThFwOv7RaRIOTVfPMVr
	sUmpOvt1Xs9Ct/jIlI/uHYP2S5fp+ljkbt+R69Y8yBoFxWjGI+cWXT488g==
X-Received: by 2002:a17:90b:388b:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b8ea0267b3mr4710269a91.50.1797252759651;
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16810635a91.13.2026.12.14.04.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Hari Bathini <hbathini@linux.vnet.ibm.com>,
	Tejun Heo <tj@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Fix missing namespace and cgroup sideband records
Date: Mon, 14 Dec 2026 20:52:23 +0800
Message-Id: <20261214125223.3150-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When a per-CPU event opened with pid = -1 and cpu >= 0 requests only
namespace or cgroup records but never added to the per-CPU sideband
list. It therefore misses those records.

Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().

Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespaces related info")
Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..47b6f16e1260 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5366,7 +5366,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
 
 	return false;
-- 
2.34.1

