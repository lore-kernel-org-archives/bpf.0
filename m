Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523093;
	b=CrLCG9ydqBU2BC0Z3dpoGWf6aF04/YmKDTNb1C4oNnd5a0H3qR/ILsLknOqfiPc0TDQa
	 yD5qwWSpkr11wZT1ebg4iKgd9ubs++3ROEzYxhRNlhE7fqGvzY7RzYOapetWUwqFeZKuh
	 lPBp1CIVPKvqWwv6Mf6tIcqpDdkhkrLm1j+NvG10EXhzeYSoUluHxS/2JI4hB1x14qzPG
	 Q3w36ZGipPYrUc+SBIumBw7h7444pbspyKN+MqO440lWDvyReDpfuqqzxA3e2kh/w4yJw
	 wncDmR7igZaC7mu9sd2gbqlgCq4e0pkPOfWMQzc10QMMgQtV/yryZ8YXiTVrXnCK0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
	b=jtHL0X1b1BIR9D59iq8J7ldc7n8tjGwzk27V6BKQ4Sq84v5gsVSVWJv+NP+UiY4xHFA9
	 p8QGAiyKmAL0LHUezcOGxQG/4R28EWVq1+cebJkrW+5R8CLfUOSIRy/twNKUfOOC4w/ra
	 zh8zZu/v87o5bZhsx0tp0nuYqGb+IoOxABJL6OCa4W3JAL22NBfA3LX4k9Dru0xiFQY4W
	 1Ss8g2asD9zQhVEoYCp4cgRxmDoi6jDu8+RU9Rh1rfjMXeeGx+mCIZBSlsfGt/gd4bIM1
	 sJDawybqop3mEhQxTj3PtSfh2XninHVrEoWWkpu0XgPQJHunwhcqj2oiluiFaCVqN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YvoqMiwY;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50D8606A33E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50D8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YvoqMiwY
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso1145601eec.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523092; x=1798127892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=YvoqMiwYbB2KnrsWRT+PhKcotrpGFgGYToFgE5tPs5k72OtWfyFOSiMIQX0k6NH0zm
         svB3JfresdYn7iwJ0HH0IMeU8UZRaASqPxFepIj9qljE8SmPdYrl6n6QR0uy7gHFy1oG
         kLCk7L9cP4d7xmGMDmdWE13DDrxb++w0jZq2tGmaWQvc1arKHtGWKmzl8yzONNpU/snh
         dld98pIKcUa8LxzOHlFr5NEAPT1ATIyk+IRWWSGahGJ7Ida93+2E/JnnMWX4Ty2AxT4P
         crA0L2ea1sg7QaTkX5dOBZp+gcv9p44vBDfpBmM3fkjmUIMYo4GfTup4Ir5WhKoMUI0Z
         gFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523092; x=1798127892;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=ohWdJ+aex00ieKglVZt72kV6duHKvxc3ILFpWhlbeNzb8SWkeHus5e9gzyszujz0oL
         +LhHjJ6jfGTeNgEK5GfLNiklwwefM8cw5rVAbreM/skm9LA+ydP5sK0rKN5dHr9OlqVg
         cKj4R5nQoYdVipaJEWAhlRz0Lkq2eHPNlYMD6i5uXY/Kowulxr9yt5FrNHKVAmgUZj04
         3OQS1PXDKzOvwYHLjhk+529M1Iqcy5xCuSGdD7VYT1lE694C7ko7dgoPH4PT/Zz33RON
         1fDC042/QObm4d/LPdeUMwb9VftbYDVWSylkp63yx0R98BH+B3+C6gEHP0UZUqpjnYiI
         FYag==
X-Forwarded-Encrypted: i=1; AL+hErFn9ssZezMEjjlI1yyA/mB89d7yKtl6Nb1l2SEJN2Rf9ZY5atRPhPSNuYYyhVR61VaE7Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJa2GkTlvq8Hs6zAeT6XGCSC2EeHPNLfUAfhuHzXcyom98Wt/T
	JVkGasvaqyi85FYVqazbewS6/ZUg4bPmab0Mkor73xwvsdIR3v2dgRh3p9ljDwpflAhqKVaS4eJ
	MunmDhw==
X-Received: from dybmf41.prod.google.com ([2002:a05:7301:929:b0:389:e6cb:b515])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5408:b0:386:a193:9afa
 with SMTP id 5a478bee46e88-38a725a4c13mr2751427eec.11.1797523079755; Thu, 17
 Dec 2026 07:57:59 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:51 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-1-surenb@google.com>
Subject: [PATCH v2 0/5] VMA locking API cleanup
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
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v1 [1]:
- Added Reviewed-by, Tested-by and Acked-by tags, per Lorenzo Stoakes,
  Chuanhua Han, David Hildenbrand.
- Changed vma_start_read(), trylock_next_vma(), and lock_next_vma() to
  return an int error code instead of an ERR_PTR() VMA pointer, per
  Lorenzo Stoakes.
- Added a patch to handle !CONFIG_MMU consistently across VMA locking
  APIs.
- Renamed struct vma_read_ctx to struct vma_read_context, added
  vma_read_context_{init,is_mmap_locked,mmap_lock,lock_next}() helpers,
  and converted fs/proc/task_mmu.c to use them throughout, per
  Lorenzo Stoakes.

[1] https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (5):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 144 ++++++-----------
 include/linux/mmap_lock.h          | 169 ++++++++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++--------
 kernel/bpf/task_iter.c             |  57 ++++---
 mm/mmap_lock.c                     | 244 +++++++++++++++++++++--------
 7 files changed, 443 insertions(+), 277 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

