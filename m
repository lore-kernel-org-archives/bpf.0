Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167306;
	b=2qAxcvX60prdRL0VXWUXy7w51cNBm6kPImYfRvmilo/Kb2P1pIfQHRk3MRuGV5kck0gd
	 pBhdCVoaVjxSz1YhiRQuFV2e+SkdDvl8VFzisict8SYOFPBJIT3KQLBQ71iWG1rSqskuN
	 +5fpDz2pUSawHBX8MhUoO9N/01X7wzyEdHOt5+x3GFESnyKbLZFrEwzXYCCO+4qqd0Q1N
	 m/2PNyS3mvVPbIP+n4JhsOhJLmKWumRitYVFB7AZd59i+XmBBbqF7PgcJUntQsmbDgTZv
	 xhtJf9jmtgyX3N7PK0gdh0GZD6u2yDPIHBMyxWhe5Zv6LSPXFT85ScIdrJAvSzVnU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
	b=1ub7Nhs2X5n1t80iyqMjgpMUpciwfedNezeDSy416OadLQLautQFDOqc/sU1k+zwFsSu
	 B7ass/TZI4aNgMsax6pM+Zu9hlxwGQVqLeoORxte6SMVuiTIYKVZ3rZXOGHfVAcZCFx/p
	 jr7pmTKO1cH5hzBFcHWqT3LQEMN8kNlSTKcgfQMSO/poIuKnH/F9e094Y0udslpBG53Oh
	 hFP4NsY9cpHqI5zHPfpbU6wpqrSsws0GKmmW3ZYNMtR3hT2P1tzG+dQnpEd6Rrg3Pgp6p
	 GdXnzikDentUMCmUiMpoERkhjdrcAi8TdvPZWBwHcEvNVcODsL5OBg2zUZ4G2po3hFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UdIBiwBk;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E099606A331
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 23:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E099606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UdIBiwBk
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so10062259eec.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 15:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167306; x=1796772106; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
        b=UdIBiwBkpfiSOwZe6t/cMactTlCq74t1TyNVGnWZh1QqtcyzKoKWbYnS7OGTGtW4V8
         nbwO0V6lkeMU5pFG9kwdqbaaRfwT2iV1KfHiTl9IfX8+kcUJfPQA/PvYf5juFTr8jgMY
         9Tu1YKs4FjJ8uldU1TqP9FiDPRsUAXkQme6sCw/tf5qhO4eGindpJjDoF+qPshrlS+IL
         Ceb84OF757aWsMa89VNLuNvkN1TCdD1VgYAAqnwlfFIn1EknGfgPNg+GPudvfGHYofIy
         jszm9VU+Dvj9nEiQmntU/0YNrVAlAH7alvGzxbAO6mGs8LxlLiteVJz7kgVSofFthekB
         Yt+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167306; x=1796772106;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
        b=VwGGVs/ziYkvn4In+EzPkg+K9R41QGfnUE8X0FWoSSCXmt5McDCGJ7sol8SE362Jbp
         sEwDTDBxJ9U88EzQ8JEGLOLPo2XvOCMoWCe5vO+Hqe/wT4LgueJ23NFFI4we3UCoyDR0
         sVk10Gl6rAuOog7RPj8Xtl241YmyaYCjcneJtmZQm9FL0y+ympmeyPFhR7QrYdqyLtam
         XsFWeGnpvcpIYAHNIReNU1NAiW3SbUisNjOP4hXiMDOTQ0ORaWMyS8kJZWaStqELjYbz
         lvMq4YKBHlkVoBNfZbZ4uLmZPK6j+vcHn0EtAT5UaAFHCU96q12m6CMrfjQHyiF0Wea/
         0p7g==
X-Forwarded-Encrypted: i=1; AL+hErHBhgXRld/Y9WL4Rhl5Z6+Mm6Ki8qfIWa3rJEpJZ9JbNIxsUqBihEMXt4Gr6E9ak6z4a84=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xRuWpmzw8ulXgUnkEUBeJ07KgukJT23PMLkrFhA3WXObVEnFA
	MXiczNCN7hZiy2cOrsKFtOqj8TRBy+ppxDgvsvzhYOayLQcUU4keHupswsA3GWth4T/EyjpD/JI
	jCstkTkgmsQ==
X-Received: from dybkz3.prod.google.com ([2002:a05:7301:1a03:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4d11:b0:386:c666:ec45
 with SMTP id 5a478bee46e88-386c666eeb2mr21051696eec.12.1796167305173; Tue, 01
 Dec 2026 15:21:45 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:08 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-9-irogers@google.com>
Subject: [RFC PATCH 08/16] tools headers UAPI: Sync linux/perf_event.h with
 the kernel sources
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy the PERF_SAMPLE_HOST_IP and attr.mmap_bpf additions from
include/uapi/linux/perf_event.h to tools/include/uapi/linux/perf_event.h.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/uapi/linux/perf_event.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/include/uapi/linux/perf_event.h b/tools/include/uapi/linux/perf_event.h
index c49fc76292f7..146df3041c31 100644
--- a/tools/include/uapi/linux/perf_event.h
+++ b/tools/include/uapi/linux/perf_event.h
@@ -165,8 +165,9 @@ enum perf_event_sample_format {
 	PERF_SAMPLE_DATA_PAGE_SIZE		= 1U << 22,
 	PERF_SAMPLE_CODE_PAGE_SIZE		= 1U << 23,
 	PERF_SAMPLE_WEIGHT_STRUCT		= 1U << 24,
+	PERF_SAMPLE_HOST_IP			= 1U << 25,
 
-	PERF_SAMPLE_MAX = 1U << 25,		/* non-ABI */
+	PERF_SAMPLE_MAX = 1U << 26,		/* non-ABI */
 };
 
 #define PERF_SAMPLE_WEIGHT_TYPE	(PERF_SAMPLE_WEIGHT | PERF_SAMPLE_WEIGHT_STRUCT)
@@ -468,7 +469,8 @@ struct perf_event_attr {
 				sigtrap        :  1, /* send synchronous SIGTRAP on event */
 				defer_callchain:  1, /* request PERF_RECORD_CALLCHAIN_DEFERRED records */
 				defer_output   :  1, /* output PERF_RECORD_CALLCHAIN_DEFERRED records */
-				__reserved_1   : 24;
+				mmap_bpf       :  1, /* filter mmap_data events with BPF prog */
+				__reserved_1   : 23;
 
 	union {
 		__u32		wakeup_events;	  /* wake up every n events */
@@ -1093,6 +1095,7 @@ enum perf_event_type {
 	 *	{ u64			cgroup;} && PERF_SAMPLE_CGROUP
 	 *	{ u64			data_page_size;} && PERF_SAMPLE_DATA_PAGE_SIZE
 	 *	{ u64			code_page_size;} && PERF_SAMPLE_CODE_PAGE_SIZE
+	 *	{ u64			host_ip;} && PERF_SAMPLE_HOST_IP
 	 *	{ u64			size;
 	 *	  char			data[size]; } && PERF_SAMPLE_AUX
 	 * };
-- 
2.56.1.915.g69d5ec7298-goog

