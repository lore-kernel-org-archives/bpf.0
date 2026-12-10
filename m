Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881770;
	b=EooLecW7wKcPw+Yo+izBqO5xPpGHQWzB4I++jMP+JKnTuOJ84dmOFr8ksV5RpEacxwqS
	 I057gBub7W4Vl7rAiPYCo1NhPoLbX8Cj4xIBM7dIJSHdw9Usf62zO/SpArKL0j3r9CL2i
	 EpHweXnlC92tnDQQTyzYTMvzQ+gQzbdXFM5L8z3lWHmGIGoful4YosJUXIMVVpFP8Af3t
	 FOxegmqVEsi4CWG/zKdlDz5KiBVbdT0SzHrTL9PpuVs+afKAe566QfA7Os3Cg11nwm4pN
	 Y70gfI4z9dZMeD4E2N88tb6xVApN0myaxgDI009uUwSqwUHxX0Jt77Fmn7FJEZ89WHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7eoJDF8YPvxVXeX0d+yvJ22GjtokpJQ1WHTNhQzdeoc=;
	b=jK6bZMHxOB7MRUE/RBW8L/uSH9F3hFUmBR1PU0X3KKDy7kXwggY6XxJcOAPlvuL84PcZ
	 beu9LuoMQos8PaUlZTgQFrqsOb2wYD/l6/7HOeW3kQJvsn7Z6ptuZKNFvNK9YGVU/wltX
	 XueA0l1hUmAeRRcu10LJSUF0cMimvoY7FamJUFETSTsPyiUOEtYg9z+DbbcDPc3OVpC+n
	 IncoJXJtDHLjR+h8CSZFfIxjJfcPXgYjPL8q8pQ544AYf1AEbHCTaI5GD214Ia9DzDVEa
	 8c5GvDbtlqydKuI7JOdcYuL91Bke4Q2CLYKLAzVKXqh89eyu34fQIpGQecGpfOfnwaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwkPy3nX;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135BA606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwkPy3nX
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5adf7eacdso617868c88.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881769; x=1797486569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eoJDF8YPvxVXeX0d+yvJ22GjtokpJQ1WHTNhQzdeoc=;
        b=YwkPy3nXqxgFOugGOlWc6jvX1eJX+38BKHTswed5sUu5OV4Z0bKHuU9QzgXc6VOGt4
         rEopbwClZmKg/4Dpz7Ecuv7BIqQr5KTMVQkWD0s+Q3DKPnVXl7FEwsIH5n6SfmKoKiAF
         aFTYQSO2tqxoI1JQYb0JIsfW4nUtlQlTJZYwt7vgX+6cxIsy5/zVs75CEfUMUCyuKlNN
         4OVQ1DRShFZD9KtxDUclil+Bx4NKazOg7/1FQT+n4G1ZJwa9D6RVWPAKGf7KWKCylMVy
         kNGHaX6DhP3zRL5qVLDaiTNDkwdYlnVz53BoYFZJ0f8LxZxOgI9mmO7RXjwZ/NOMRf0A
         UPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881769; x=1797486569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7eoJDF8YPvxVXeX0d+yvJ22GjtokpJQ1WHTNhQzdeoc=;
        b=Dhiso0xnAgm2KD/3rG3t1C+LltYrQpVV303uEefrbFtpMNoP6WnnjTuIT/wywt/1+5
         +mgZ1H7YpUlo3tCBe1YYZvgTbo62HCYlpKo/zKkvD+XGN//A5TusxuBYaP/C6SOJHt1n
         qvdbl7M3sT8t3anOP18Eu8a9zmfxwypNEEi31fM8HIc+ZQC8GMioVr7/uOTVx2/epvgW
         6BTYBAo0dxCoIuyOBckq7mbkksGsJ9xA06odQzL9lgDfj3PWUDbook1YVk94KOGdpx/S
         Z8iUYZIwvr1JG4mdF3QfCoknMhx/0j6onkIJc/KFUmpuLSniZUXdTAc10Cxd56uWKxBh
         GEGQ==
X-Gm-Message-State: APuU4Z8uLmpUpfpJrhDu0ofddwtUclI0WaeKLiVKEkComqBIO/FtXhVw
	oxXqAXA71yQfGSAh1UntGklN9smqyuC+c/grwMJ4xQTsNjBjIYr+f2pBFWdAiAog0aTQgA==
X-Gm-Gg: AZFdTZcHzSxLHg/cLVM68qh8XLA5qYjTMrUMlWhj8P3O9mPqk23zOHlOCacQpY9nxFN
	heBO6vdaX0/W/ykfHD4dcmNzGiRmPTooQSHrgzpmiy2eT3KmcVhd+NEB224Jfpqt9Odjot47JwJ
	Bkfab61hY1E7PvLVlztUntFqlTgsyvRya5vZu2aR3KCe9XVY2As69QZGhSm4LA7fcC3AdBtQ8aB
	OGrf2sauJiwrAvFFL+KUVMNAKOwzXny7BbEdWbLtVUzBuGs7a0RsM9LdGfzE3vlzYKT8oNd//qF
	PB5rgb5jmDGSPrYQiNHmuApXczGBlhhankM+OZIhegbDPrrYeUGA2/nz6wEcMii/63DepSXRvub
	kLRDjlxx/UVCV/uoF5984324yhoxbUF01XXuLclljxL5PEEE7buJDEnTW9WI57DFzk8skryc2wQ
	uyIrkME3z0ejTdEUAJgb98ey18BPqR3eVcHMzW9XKZerncG3TaKdMJ/HSwWGXJgsDnVwvwNO7be
	lCh2a93WhpesK8uNL2a1kJf/pzy3u6s8pi9WyWZizY4+hLj86e82sgAhv/Zhoy9D2ffzae0czAv
	1xEzSLfBO/7xUi11AYNNS5ju0t53Cscq4HoFrLDBDn5NmKHpEbUo2tLiA7UvB+kmppM03xc5I5w
	=
X-Received: by 2002:a05:7022:b194:20b0:1b2:4e2e:d95a with SMTP id a92af1059eb24-1b5fe6fe6bcmr4295172c88.2.1796881769075;
        Wed, 09 Dec 2026 21:49:29 -0800 (PST)
Received: from shun159.localdomain (softbank126147000098.bbtec.net. [126.147.0.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm13558157c88.12.2026.12.09.21.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:49:28 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf: Report RCU-tasks quiescent states in percpu htab prealloc/free
Date: Thu, 10 Dec 2026 14:49:09 +0900
Message-ID: <20261210054909.2538182-3-dreamdiagnosis@gmail.com>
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

prealloc_init() and htab_free_elems() allocate and free one per-CPU
value per element of a preallocated BPF_MAP_TYPE_PERCPU_HASH or
BPF_MAP_TYPE_LRU_PERCPU_HASH, with a cond_resched() between elements.
With 4M entries on a 2-CPU VM, BPF_MAP_CREATE spends about 2 s in
prealloc_init() and the deferred free about 1 s in htab_free_elems().

As in the percpu array case, cond_resched() is not a Tasks RCU
quiescent state in any preemption model, so the task stays a holdout
for the whole loop, and synchronize_rcu_tasks() callers [1] and the
freeing of BPF trampoline images wait for it.

Use cond_resched_tasks_rcu_qs() [2] in these two loops.

Non-percpu hash maps are not affected in practice: their elements are
allocated in one block and only linked into the freelist or LRU, which
takes about 0.1 s for 4M entries.

Fixes: 9147efcbe0b7 ("bpf: add schedule points to map alloc/free")
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Link: https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/ [1]
Link: https://lore.kernel.org/bpf/9d444098-7c03-4163-af12-bd0a79a51443@paulmck-laptop/ [2]
Signed-off-by: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>
---
 kernel/bpf/hashtab.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 6e2115477cb9..e6e76a805809 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -378,7 +378,7 @@ static void htab_free_elems(struct bpf_htab *htab)
 		pptr = htab_elem_get_ptr(get_htab_elem(htab, i),
 					 htab->map.key_size);
 		free_percpu(pptr);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 free_elems:
 	bpf_map_area_free(htab->elems);
@@ -437,7 +437,7 @@ static int prealloc_init(struct bpf_htab *htab)
 			goto free_elems;
 		htab_elem_set_ptr(get_htab_elem(htab, i), htab->map.key_size,
 				  pptr);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 
 skip_percpu_elems:
-- 
2.47.0
