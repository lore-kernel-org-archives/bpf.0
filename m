Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881767;
	b=UjDrqHCTh0XIb2YyBYkoypDjq3IKMdR0+Y2QMrWQOXi3OhnNlu0nxl0LEPVEhO8n10pH
	 4TfpRcqvn9qsU8WGKxCEBHXHUBXPOSKMtNuKWC59Iv6UYvBFECkrchVpWup3mSffNkngI
	 flhWKImqOn4QJg57PKK1t3YpCKSP3NPnh8ZKq4zohdWKeF9vESMag5+poE5NAnTlKi5Nu
	 vRRqROz7I7y3Ca11dDJ6ArB6eDUT17cchxdRkisWOsR1SB8rssG9khJ6QzrohFXO2vARn
	 rFc4OB5CVHfFE2NVGNxNms8jDFkfHH/80ZpXew9kI+fXbyqHQbSc2FvzruhLDnofkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+f/QcEnaQkdKtVN/DC+WErgbLobgGbit+XMa8uSvvnw=;
	b=5Rx8oQf+hyUnpHvGGeFm0aE5nTOb909If420v5Gm22LNnQUuMxhapeOBICpfI/akBHHR
	 WGBX4lIsRQ2E1y+KMaw3bNL1B2lN+bWKaWwDlNe/LhqmOD09rMjfeHRnOVOR8t7IND1wG
	 ykZ5O1lqiePjllsmZw4LZQflHyB4qmV8bHIKcwZH0rPE/S405bCe4jWC82tdg9yqAhLFx
	 eKq9IR+i6YvTojdolUZuq4JUTbFi0/rrxZsZlVErk6aH1zAhiZu/HJPzv6yddRvq5OeA3
	 /miBLxMCEUbn03vzodbfzQy4ufbnFlYg4h1p3K1Uiob5cp9eU9+2wJ3V+M1Ktq6CaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/vdElj4";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3890606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/vdElj4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2488537c88.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881766; x=1797486566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+f/QcEnaQkdKtVN/DC+WErgbLobgGbit+XMa8uSvvnw=;
        b=A/vdElj45PsQQ+FmSsI9XTYjc9pamVh/fMwwC14m8U/7HMky9Kzad6IxlWOcL5ReUQ
         QbJ2Cy7nq0i//dOYSxaYTN2RMHFk6p66mo8J/GQNl7YASXLsBfDq31PF5K0WpDAq90lS
         OlBgfH7kwVDxBKjAjd0UyXI9WVbeb6M6GT6ui3pF/sSdl2dogV0KHYlAO4H24WnSrmdp
         8YiCxXBxl4/6lT2phSuSJg8/h/cJRGR1mLWVxPw1qNQD9IXV9DemZFhxV1YAvajqener
         77pYqjXqomMtn6+etutlOzcJ+GMif/yJEQPOA9JFH2Jcum/0WRMa9uFuKZTxXm1rGj+X
         mrLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881766; x=1797486566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+f/QcEnaQkdKtVN/DC+WErgbLobgGbit+XMa8uSvvnw=;
        b=eAXvkk6FdkaqRYD4M6BXZVWz9OiBZjOHmaRhE7DsaytC6cQiIen6ldFyGH27k2psse
         BgIg2Iw07f/1k1ICV1bYvh34+AvtSlKbki+iKKaDecDcg607bWF8TO67lM+pWMFH0bYY
         Kxsj0nY1qa5JSbBcKeFU0ZdGVCSqKwGP4q1dtqaEUgdVXD7/rTlDT1CyQasjZ5TUmcbT
         kBThKbQyOrEHIeAt5QgK5JQmkRftq8BWtGKJL2s6zRgLrvc+2Fwc1RjuiObq72Vv+SM9
         01vftbl/npyqSKmprL+qdkxQgCtfL92anQ7jIeofVn3OuYqqIPI7Ew9W1+C3ZqPZgu3a
         2nVg==
X-Gm-Message-State: APuU4Z8g4HhbzFLogEcDNDhuarSMK2IFxeQ94I1d+qWQSwLnRTmAqBDp
	Aboer8fC+2rEnUv7m6ejOvxUd8ssF0gJis8wHg0BFIc5itl6Cm4e7fbVICpnKxMZIQuS8g==
X-Gm-Gg: AZFdTZe+gz8pr94Ur08t43+lRluKZhrxpgV27l4modKaMNksfyJOrJdHJgz0MU4qOCR
	Qw1dc9l+jj8AkA1cFUNwLeY/MNI7o9eMmWosBJIcGi3Wc2h9RMz8gnYJXpg49RAI6Hf2TwqEDGM
	IrH0UVwIq9+dFimkToMRKpGIl45wI1aPHbDFbM+JvDGex6fUqLhRjqHBNvEfJnGNqU5cDzvtrtA
	rLH960PDtgu+c6H9hQiaJhvcI8gl8wRQq4UOpkMIKTB7s3IYJBnsaMUnkyF+GUmKliG5UpshwlV
	Yrg0s2T7bpraPHrmIfvzbXcmzqwBzIxsufIipBHgah2fcCXSSlE9nrzvKFmTixaNPghQOji3Phg
	rbTIQv9pOmZnk9cgxzgxmLiaLNA44gRPcTkCYQmDpJF8/dnHWAURoN5yHRsPOPveLKPgavLMfX/
	vtemkMYAMwtlDewJnZxkWtCgZI7ZFLBOVkyriE7Rk4S/MGPKECw1bJbdujQ6eF+uOmV5GxvOJRy
	g7ZqcqNA+NUha9Pa9TyynT2YI+TTRh1UtIc9zzfVVa0Rd9Z0M47xQj5cgtxUvZ4sOjDdTLgqbGM
	sY79HnVZ0doLOiSMrfhc4qaCyE3tuKiZnHKsrgCCRlnsPSnvBblCYcq6wvQRBysIAIZA5qHLqsA
	=
X-Received: by 2002:a05:701b:4191:20b0:190:da74:2c89 with SMTP id a92af1059eb24-1b5fe832d19mr4093955c88.21.1796881765923;
        Wed, 09 Dec 2026 21:49:25 -0800 (PST)
Received: from shun159.localdomain (softbank126147000098.bbtec.net. [126.147.0.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm13558157c88.12.2026.12.09.21.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:49:25 -0800 (PST)
From: "Eishun KONDOH (shun159)" <dreamdiagnosis@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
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
	paulmck@kernel.org,
	riel@surriel.com
Subject: [PATCH bpf 1/2] bpf: Report RCU-tasks quiescent states in percpu array alloc/free
Date: Thu, 10 Dec 2026 14:49:08 +0900
Message-ID: <20261210054909.2538182-2-dreamdiagnosis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210054909.2538182-1-dreamdiagnosis@gmail.com>
References: <20261210054909.2538182-1-dreamdiagnosis@gmail.com>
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

bpf_array_alloc_percpu() and bpf_array_free_percpu() allocate and free
one per-CPU value per element, with a cond_resched() between elements.
For a large BPF_MAP_TYPE_PERCPU_ARRAY this takes seconds: with 4M
entries on a 2-CPU VM, BPF_MAP_CREATE spends about 2 s in the
allocation loop, and the deferred free (bpf_map_free_deferred() in a
kworker) about 1 s in the free loop.

cond_resched() does not help RCU Tasks here. It is a no-op under
PREEMPT and PREEMPT_LAZY, and where it does reschedule, the switch
counts as a preemption, which is not a Tasks RCU quiescent state. The
task stays a holdout until the loop ends, and every
synchronize_rcu_tasks() caller waits for it, including
ftrace_shutdown(), which runs under ftrace_lock and, when called from
perf, under event_mutex as well [1]. BPF trampoline
images that are freed after an RCU Tasks grace period pile up in the
meantime.

Use cond_resched_tasks_rcu_qs(), the usual tool for this [2], as commit
7f1e33230b7c ("bpf: Report RCU-tasks quiescent states in do_check()")
and commit 85136bf22404 ("bpf: Avoid soft lockup in
__htab_map_lookup_and_delete_batch()") did elsewhere in BPF. The
automated review of [1] already pointed at bpf_array_free_percpu().

Fixes: 32fff239de37 ("bpf: add schedule points in percpu arrays management")
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Link: https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/ [1]
Link: https://lore.kernel.org/bpf/9d444098-7c03-4163-af12-bd0a79a51443@paulmck-laptop/ [2]
Signed-off-by: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>
---
 kernel/bpf/arraymap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index 133f189bf6d2..2a95c189f258 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -26,7 +26,7 @@ static void bpf_array_free_percpu(struct bpf_array *array)
 
 	for (i = 0; i < array->map.max_entries; i++) {
 		free_percpu(array->pptrs[i]);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 }
 
@@ -43,7 +43,7 @@ static int bpf_array_alloc_percpu(struct bpf_array *array)
 			return -ENOMEM;
 		}
 		array->pptrs[i] = ptr;
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 
 	return 0;
-- 
2.47.0
