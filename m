Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595265;
	b=zF9RLyI7tzc90sLSxHPHxnyCerOg35Bp8D5/pTgfWP0Q7ygYzFq22MyuFYq87d4ZjCo1
	 NNebnNr8aj4YTYU7A7t0oaC81sFin3KxLsOZZnUXElX8LU1JP7e7rLaduK4ObVaqNBys+
	 T64iwc1b5mAcsQw2IOZMddWQRmEVPhTL+g/bc3lSLp6wXKuJljMHLEigyFKpdMz1pHcxF
	 jImrkfhQJTfOhqfGm1m/38sQG/Odcb3K4PKc0wyagneyika7QRdBSdG6mJhmCmoXL8sbo
	 WqV0LtWfPQ3EOLfCwAm2shbT3/c8OeScpg5EQLq4YgIX9cKFOQq7X6l1s12qtlPL3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
	b=z4PIi34EkN3ANymnCHWWtoZnQ5m/4xSloafVtf/vY6uuORkAvhBzapbva7PKu5texptW
	 jXSbE0jy9FUqcPV/70X0cmc0uyuIhjtuQ04M9jeiR0DG0YARv1GSBtrCHxGTI19d2b4vP
	 weWgAJsYB3yeUJPv7jOKCNhlkeQ3jZC8nvqqRAro2L+Rsjh8XPesJya7hg+p47Sn1K0t/
	 dfg/wN/ray4hG5pR0OlKvuXmUksSoR2XKVW7iZH1qCOskhmwcA3ld7b304IVGQOxss4LN
	 k7vBSxOZ2XBWSUvovmY2JNKDELjlQHrUi5+vPhT2W+ZIuf92Qqd2WB/XXrkJHJxoKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="e4qxDVP/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0C2606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4qxDVP/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4630129eec.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595265; x=1798200065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=e4qxDVP/9Aoebma8qEqC2KYLjLIdtIqWDhz8ewrEDAm62BpFuhaMzsv2d/MDTCvsFO
         y8DEMceLi1AauEIbBlwabw+5i/ncCefzq053qw/XNivNpjmwMsWovE4VlP087aPucpxL
         Y3DJbER3w06GaEFFr2usBfeYJ6oMFClZua6EYr/Ca3zEVIb9osreqMqfmf6lFvSzyRB9
         BgrLBouiT+ObBqMGuKqFUFTKZhTwzeAB9kiCvgT0nAbN/+tfgsjOedtEjZI5V6X5uGTM
         Zn5KZxodHgeEIu2AhJKGOEAirsEM+97XyaCSceHsSZFgIz3EB47ZmzMO07c5vNXqnETU
         1NKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595265; x=1798200065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=xxGPa5g1UJ4/skpWSSmQlrRvRMKdr5p+1sHwGpBadDzukJAFNapd3GGnkDcbexDdXm
         5pICp9F0xxesGODi3/3eHRsW5pU0DWh2jdpA0XpWqbY9Qp2s5gB34za0I6MKJtxDrM3F
         6KbRr0ZFqK1IncYb5fdr7qsUDAA5AlHL28onI2m9hBkFuZTXAVdvZArEkua9zG3W2Otf
         O+huroYQwFkb5YhUVgquqBnk8zDK4nyei1opzdGcPwWMgMyxtTxR38YMsOIuv1i8qlpw
         HMGCkrfz297UR6g6Z3JqqXOogaWDFQnoLiI6v+ISlL49LpYJTJ3JMEDRCGCoqarKgPLP
         aXkg==
X-Gm-Message-State: AB4q+uEeyivrPRY7S8zt3hPkrs7Tzi8Kesblwop3R85Ihk6DPUKYrKtT
	4vcjy+7JqPFtDptpimq7oQU/l9xN3C/xPhyvI7jSRXrJfBoHYyysZ55lAXO+zQwVn5L6PrVFCPD
	3SHgYrL/T
X-Gm-Gg: AZFdTZdBPxRWLxa8Dllh6pFX9TmeE/J0l45K7Y+oq77tH1Rc7mK+UjlqJTP3aBkiZek
	sHoONq3iy1Iq4DcpSVDuBxkaEbN/Pm00rQYmUKF5IAhdaWoLrNhSsVZQHYpFLZ9/8xPdE35CfTI
	nrTXY4Tj3R8HJGDEX0I+7S7q1/GzsUeCrdoT7ebKvQuwN3iqVscHwZV4/uCmsCE3exId6oyXYV7
	s65OSd3Istg21nBylH3NNHLuzAHai19Y79z3ERiyXWmBQzch3CZbAJJPmT+XVKZH2wJL/KucqPp
	eJqsmutxXIw6fDjGP77msZsdGI+f2Ypq+T3scmpnngY6EEP7z5fR4MMAvEGidOtIPG1yFdb3EW5
	xoddeTMHbi+Autu0JUFdCfkKEDE+uMBbuAC61FeOzxX+PVhb4ydkCaWoQ22k4XxYmyPx+gAGhGG
	nWFCWUhdFdIbt0tnbEVNilIlE9019xFGk+N4nzG+RCaDkheL18Fx4zIK/n1/dy7rMqr6ch4pzZQ
	F68j1xLp9ArPiMPMFvwfkGl6nX4AQixjWSfKuBuc3PBT4+7lzPWs942xWgYILBmkKxTwIrkNJ7n
	sJas5sXZl4g6mK1UaShMk9PFoNkX5sbRBI9dr5ssH4ozITCi/nIwgRljbyb8frJQHmX6i7gnaOy
	3hrVTKZXxKiGeozbSjLUq0Ieyzp/DYZMUIhxIJ7pPGUK2gsQp3vZEYe5ZklgREpGKzDqq/NnX17
	f25QpPMog0MwtUvrzOB0GOhvjOFue4BvhnDqjz8keEeGs2njahaHDy8enr
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr6787353eec.27.1797595264358;
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Date: Fri, 18 Dec 2026 17:29:46 +0530
Message-ID: <20261218115947.11385-6-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Check unshare and setns against the bound task's authority. Neither
has an LSM hook, so they call KAP directly. Every namespace type is
checked, and setns checks the type of the namespace it is given.

Unbound tasks are not checked.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 kernel/fork.c    | 4 ++++
 kernel/nsproxy.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index eb198c8df..4216a2de3 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -52,6 +52,7 @@
 #include <linux/cpu.h>
 #include <linux/cgroup.h>
 #include <linux/security.h>
+#include <linux/kap.h>
 #include <linux/hugetlb.h>
 #include <linux/seccomp.h>
 #include <linux/swap.h>
@@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
 			 current->fs != current->real_fs);
 
 	err = check_unshare_flags(unshare_flags);
+	if (err)
+		goto bad_unshare_out;
+	err = kap_check_namespace_flags(unshare_flags, "unshare");
 	if (err)
 		goto bad_unshare_out;
 	/*
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3fb1595a4..d41d7f5e9 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -25,6 +25,7 @@
 #include <linux/proc_ns.h>
 #include <linux/file.h>
 #include <linux/syscalls.h>
+#include <linux/kap.h>
 #include <linux/cgroup.h>
 #include <linux/perf_event.h>
 #include <linux/nstree.h>
@@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	if (err)
 		goto out;
 
+	err = kap_check_namespace_flags(flags, "setns");
+	if (err)
+		goto out;
+
 	err = prepare_nsset(flags, &nsset);
 	if (err)
 		goto out;
-- 
2.43.0

