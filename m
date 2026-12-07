Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630408;
	b=WawFztszIfQ/2Iycd9EQCLVsZ1928+cuWkqe0VVM9y5tg1K+V6KS8D7jee7aIu5AufYl
	 jHFlV8VwC8jdMgfWu6uHRbabEQmJ91MbsJzaD8g91oH0QZO1rHtLIDFpicZz3GD6/3vl/
	 3Oh8YL9c6RxZljcboOoOwiInD9JVDWnjCKhAEB7Al1I4Gu5Sex6jABt0/lMJAJt4nvcvp
	 KbPgp7hL69v0Owe2pXEJmXeqMUOLOAZzbs6SJSajWcFw7nP6o3raJFssadFQ2hl6XipJA
	 Rp0M03S9SzbDUIJrD8bwdY22N7XEgZb1ums7/R9X/lwNx6nrlP0Zhqg9i+KHrXJt1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SgQkUi/K6juaBhHGhCRZagLn0ntAYU1cm15OMc9vvUA=;
	b=XMbtONV3DMjN+wNUg9GBnShvkPvN7eHkA961T5o6TQYdstBMb2MVNGoXNoUA1y6DIlxJ
	 1Kp5hzpFv67J5nkBVtH6YdyLnvOhC4faV9mVm3zf1IS0mMvYKaljgWuZcLl6DO1WZ9Vmu
	 jMsTArzXUoilDPr2bNzBndQf/G6raHTgFxek6HHcpZwrtqDVB9tBX/FR+brX2jLaf+qXk
	 ryq5RCFR98uV9huBLKHBjGKI+ApwMBcMrVBmy6UACO7bRcEtaOBsTTp0aKIhz3CgauLho
	 20lQ7h2vcI3Q8l09TyzkDEzDz/JOcKk+tQ6rM0fjSEwR2SxSBR8gx103jNmRrWmnbuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIhFQd04;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F4D606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 08:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F4D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIhFQd04
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1859631a91.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 00:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630407; x=1797235207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SgQkUi/K6juaBhHGhCRZagLn0ntAYU1cm15OMc9vvUA=;
        b=KIhFQd04MFq62/YbQrxdZHKSMHiuixRjTAPDVSQ1VGg82D3+jkMbE1zHkGcokFIS4s
         ivq5pvw3zXIxwaVxf+e5mKWaTihAtSd/Ofd29XICsPBRoDbjjPz3AG1bmHqMZSKPLgut
         6t+wZVtLapntu8kP0Bw73Xtb8Fyoal8+MXbWWQPpAk4rbjyZvmNn8HrcUwY2aGb3yKbF
         XgGxV4yHj06QhRv9i8dpkgf1n22mZ+YRH36OUH2K6htLCoYG+GsY0pJ6evCKlaeEMsxK
         Oj6EgHJjl1xxYm2YnBPwQLKbkicvyAkGL42ih0CJtluwYqt5vnaP8ebP/Tx1W8FDk1l7
         +qqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630407; x=1797235207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SgQkUi/K6juaBhHGhCRZagLn0ntAYU1cm15OMc9vvUA=;
        b=irocp2D0ULfmhRQyxyWeYUZrELhytGZsn7C+Caf65HVFsfn9OUJeAIBe6Mc2l4yJDA
         9AVR8e/e0eaHo7f0g8q6Mihs/PSf1EV/t+hUoGCNp4h2r6kzJ5kWW2BQtoWDlYMoItpY
         coqKL6MTyJI6cKE141uwRTChiup1Cif+kyOCcGhN357PM9QepJDB7fpviZtFbdW5XuW8
         rE5O9bI++8zYVoCIIbe7B4bJQ53tDTKHhSdEROkvv7Ac+IGBWi4LnOSqVlTN1jxInngd
         MbAcLy9V1iGplaLospscvMlgDRE8s+1epBJ/dZJXuV/0C7UblX1xr02LTb+sL/AcCbhV
         ik2Q==
X-Gm-Message-State: AB4q+uFkMTfAorYN+UGRk1Pq4lyh+/hjkdTNDZ2XKVrbqViN/GBRqf1N
	LuTywPgI/JY/QfpDLyrJsnKRAV8Y8WZ5KHWGbpV6XxezgBIP0Dr3a0t4VvP6UA==
X-Gm-Gg: AZFdTZdjXVcDes67DONiB8UDkhAt/dfQn9nAmEQ5WCP5EeAEaAPgXb3FJlJT5rnomRW
	uUqImhQxaPQpw6u8k0HF1/rwTvywEdQbwqzhGUdbpr0OfR1VYH6Kua/dxXLCV5ggZarmcwsHeGw
	0wvdYht9IIUIWhzEJnqV7j2cfTcj2UZnG/XVFXjjQ0/27TibUrIx+/5S69qqeHkjgFV8LN1j9CF
	c0fN/aqwKaqCWq2pU0RewQ2bSQXOV0z50BrYf9p9pX0wUBONeEpXZ4mrd5myduMeDzS9JzE9E8z
	pGfVGVkjJS2JvFbRv/WYhD1G2cx6b3C8OQJaTF9WlKjSPPfzvAPZIyKL8xNJyNqDs3FypDO91OB
	qpS+N4ipOmA6A+QPf4VOXp8duLFDYfRjTCblWVzswMgz/HsPDVfYPSjDwC6b8b3zTokRMRck2Fr
	YsGMSDdh0yigntZB43DR19/u19WHlH661OJRUPgZw1H69d+p+akan45PDNvDqiyAv8uufhWFliV
	9JiN//JvkXiFBC7/9vPJ3h52xLv0mDyKACQBsQgQXfOd3si9kXkr3qS4xXKtY9JSaivnofFYOW/
	DD7EjWPw20aGj9dlkoeTcAhHIU8K9AEFIoJhxppZhacd/kFBB893rzfpraQbnWOQ
X-Received: by 2002:a17:90b:4a92:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b5e06aaa98mr9276941a91.60.1796630407454;
        Mon, 07 Dec 2026 00:00:07 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm15859488a91.13.2026.12.07.00.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:00:07 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: kpsingh@kernel.org,
	matt@bobrowski.net,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf] bpf,lsm: Drop inode_free_security from sleepable_lsm_hooks
Date: Mon,  7 Dec 2026 07:59:49 +0000
Message-ID: <20261207075954.1032730-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bpf_lsm_inode_free_security() can run in direct reclaim, from evict()
called by the superblock shrinker, where the task may hold mmap_lock.
A sleepable program can fault on user memory there and take mmap_lock
again, which lockdep reports as recursive locking.

Remove the hook from sleepable_lsm_hooks.

Fixes: 423f16108c9d ("bpf: Augment the set of sleepable LSM hooks")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..e562323b2fbf 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -334,7 +334,6 @@ BTF_ID(func, bpf_lsm_file_post_open)
 BTF_ID(func, bpf_lsm_file_receive)
 
 BTF_ID(func, bpf_lsm_inode_create)
-BTF_ID(func, bpf_lsm_inode_free_security)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
 BTF_ID(func, bpf_lsm_inode_mknod)
-- 
2.56.1

