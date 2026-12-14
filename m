Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214890;
	b=IWfXxs26441SfDhDCkri2F2X15Wf+bejP04yiqutMFDEb7uwXztaItkB8dPOcS6JQCE2
	 5zcTTPDz9GVDqtgi3cf2xHdEyLETRRmq+yvMwwNDWzBk0QDiDoK2EwJrbjiIXWAeJyF3Y
	 SlpMp0d+d7aTHSrHZua57WS9Oa7EIOe29DTYj1ZOMm6J6PcIAiLBvDOxhbiJPbgeJ76fS
	 XaOThTF/46G9SqmmXs7g0gHTqRe3Wrf0Yk2XYhqND263uaM7H2EbnIN+ZOT1Bwi/j053v
	 qKJxIID+xEr6jccZAmGT3KIiJQnSVXBOH+UcrN/fdQn5f9fxDD622SrHCfihyM6dHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
	b=fCgFfa7s9CtI+PQ2NImnCcHPAI/ejq65NMCKj1x2llI9YwTEAe6CNNmBTfrkAAvUd6Xo
	 p8Xjods9BeyXVOt/8CYgONVTb0yYTgWywoXEPJC7QuMT08XnYkArGbYX1FwpVKyDlimvR
	 u+EdJG70jsrlmSsyEMXljp2W7669AK4yN+7FlKALHD8CMKMP6C5szuIb9f6i6eKSb2YTV
	 BPbp8hmJtuyXK2+MPre8kxp6qWhAMpYUnY8DiBCqzRUd0+pPiofa9iKTxJyWnSp5eNWR6
	 jYt9UfG37I0YuXQXJvU4n77l9/N/W5Dc0YgmpY4B4CSVqRXIDFZpSlrAMeSodMLN1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD85606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso3499383c88.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214889; x=1797819689; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=UzkbTUUG3TaZ193U9lZ4icgCiqFSwzTv5p36+4UKug+wg2xl4ozZtYAYKsbkrTxtt1
         EWVuWE6bTF6yAaJdRcDw5DJwmlRuB8HmjK3WoOGl70JiGqwh35iiyY3q1txOk8oMUijq
         kS+Pt0Q5FzcF/YLm9BQluDgftHuwQHHC9mkv7UpZejjEfFOIktbAmrcAKUFa6dg+j7EA
         BALX5gMvtvrbAv9ZQRcNYXcpSdlp/34F4ICPIF+sGK8cUCha9bmpfvRBL+mDdpOTVGQl
         qsuCq7Gy+4y8ag94WORKS1f3ZMjG57qy0D+KVo8m2pyxQVHMrfnbhguCicOdpFpz/u26
         22Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214889; x=1797819689;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=a/YRmPjZVUzyBmX6Z1Keu5YLWGAwtgeJ/U/B7SZm3TGGF77J9O+evhYWK3xlyO0uBz
         0VLV6tBQEN9FgwBqgu/xoBtFyAoHyd7ZHke9CmIoUHPuPe8q+D6csZ4sg3iELtqyiEtG
         gx4nT84LEDJS0wgUjTxAQR0QfHXkSKdRaRrzh1HYL2O2Zf1X4B49cFR08ORviBx+G9aI
         5RslAEn2jQnwdk+mJJkXGi1crNVDgD2r9lphmFIgW4deALw2y8Twt+IWi4NcCsy+VIvh
         51RwUcXoepgBTw6TgLxvlL1pkEDPNeCgoVHdTif8ZvytbwHCUvwg6gny2Q1HHRsc5NVm
         15bQ==
X-Forwarded-Encrypted: i=1; AL+hErHmfXVt8ogx333HIuyZTEZf1PZchocgJa4mxHkHHaiCYekZHRpLr0cnpebd4lVFDL0DnsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z4rLjO8pCm2fX9rJNl+jcnb3QuIBp2FTMo9tTIMA8Z8O7K95j
	arPrNrZi98BpgHP6y+V2IkQjbLk/WiAkgRaQDRywcnDbQFFQcwl3fugmDEa1jpLyyWzSMAzVUjv
	yo7ZLdA==
X-Received: from dlbvv1.prod.google.com ([2002:a05:7022:5f01:b0:1b6:12ea:ca78])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc1a:10b0:1b6:21d7:4140
 with SMTP id a92af1059eb24-1b6252bb739mr3582499c88.28.1797214888735; Sun, 13
 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:21 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-1-surenb@google.com>
Subject: [PATCH 0/4] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix assimetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read().
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  vma_read_ctx construct and using new vma_read_ctx_trylock() and
  vma_read_ctx_unlock() APIs.

No functional changes intended.

Applies over mm-unstable.

Suren Baghdasaryan (4):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_ctx for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  15 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 |  72 ++++-------
 include/linux/mmap_lock.h          |  72 +++++++++--
 kernel/bpf/stackmap.c              |  78 ++----------
 kernel/bpf/task_iter.c             |  55 ++++-----
 mm/mmap_lock.c                     | 190 ++++++++++++++++++++++-------
 7 files changed, 275 insertions(+), 215 deletions(-)


base-commit: 1c9340046806af8ad8f7c53b3d05eb4f9dbf8a14
-- 
2.56.1.987.g2ec0ab4260-goog

