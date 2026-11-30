Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076200;
	b=WT50b9DsHVKJA6jk8fJQTDtbZj/MA/i4zM9swtZgG0NPeK7pboiedw+5ryWf1HhIowju
	 Do7nvUBB1uY77s8kSrGknChgzfcBjhthmQ4ZyYeDC8/J9pHMoUQV9ZdP0Co2pOH85erly
	 Pf72aHMKKiMQa7ft1VwbeGkJ6Jfnddu/oyrpril3X60QZ8LzYGJDT81FczcHe/P0vwed1
	 X8ICbnqh64nQsbA8eYGSMcpGiG4hmiTdS9X4ezEhld/L7f0E1m9SAIjSBxSTTl5kUmBoQ
	 GyzqbuoZl2/hHFSXaMlT+danXk9vLoBiEMlkmRjQwZvxl05GnIAKnkcUDzR5d1NFOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
	b=VpgleM4fMk7oFeLSfQBTq//L3PbNI9bVyi4CWzTIlcQmGaW6hzDQaiFF0+Xq6/bSvtGb
	 6KPn3wQCecG0+lbz8MQnXsBGT5khAjzaSGXMXG24ImZRu6NPaBg4zKzEnsvW7WBysPesH
	 mfkd392qzXaT8FBIZz360tihywS67YMB5BUhRe/+EMR1fZha3ZOIbPL6es57/yH8fQZHq
	 jETEaeT5wicZ9P0ewBMPNjWXXUOR+bu+XQsdJM/fpG+RTrVgv3imJVa3BozfdNScxMtQu
	 1MUn9Z4vXm3v89P0xXHoepYRO7Vxnkxcf/zk4MdqLkQrElUGp4Du2z6XrNk2ITOVXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=fNid3cDY;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CD8606A337
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 22:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CD8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=fNid3cDY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so14973803eec.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 14:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076198; x=1796680998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
        b=fNid3cDYKvLjRNlssKuLj/6dUenYFl6XLp/PCbi80yER8egDniBCPLt4r+rXAZhbwC
         TGA7ntZf0LNUNXL8C+3nb+yt7QF3YqsSs+kSEGX6alkkRyzJKTLa1MzMmoWB0kjSjYDF
         WcJeYiz4UVVdhKypA0r8xV8qnbvHSMqPdXnW7EIB7mgaALC46fy6d2n+DOCoopgbLsxb
         7egL8R2Ene0tU3QBlRSu0s9JCNP/5UogKd2cGPPD2vgxf8h/oCrimXn8dWLQ2x/oD4XZ
         rzL3tsFjhI+xM9ExzkwWQ0Nu0GoVLV41SNCXtKEzUvWGcAd27kO15wgx/1baaCh2s6lt
         7ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076198; x=1796680998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
        b=RKQ4hKDN2FC3hAJOOfbztnhb4dl05Eb33AhAruu6IZA2Ks6yhjeL4pXdFmvdRgIRfX
         sAT2tKRBWC0JKHQGcvnxyXd+P8ldTc25XeFxPRIZJS3xL9mURCw59n/XjGrfrb0iTy4P
         PKAlf0ZAdmaij+mQyFw5w9TWW3AXHckfVURMj53XF/KxprkF6CE6maQPs268l4B98jZb
         AhlpJE6+/kOMR9G90b6K8lkOPq8dVqwB1CCREFgIKxswcY0XfOK8TirtqN2gZ3jBcf32
         KS+XLNafhqPaRuQsgk0HivCNMnJGCHEcczrEqb5U57iSX61tNRtdsT3aELeV9yr8EpYg
         qJTw==
X-Forwarded-Encrypted: i=1; AL+hErFNHTJcz/dHVRyX/UieL6/8NM9N54zO0/4hXHEnSPW9cq8oTcNzYuF3Tzh+Ib8cGZwuoTs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e7Dga6vLy7SEEMYb7J7lqPFT/bUhskSGtybW7LhY9Zb+I7slH
	R8Rym44H7I+YPBAMXzYcE2gEAC6OqvYFAt0mX+D3a6XHTUaCyxJHW+tUiPUh0RFRdQ==
X-Gm-Gg: AZFdTZePKtj1Msw+CRaB9Ju9XubZ6UUW3YdwakjObId+nI5NmdNFog9gLC8UBY2hjkP
	prLi7YCOhHNbNar6TF7Y+guXtN5cyVE/Nv8NfxG5tri9z9IZCyqrBI+cJNJKzJao5r5mllg9Qc3
	uHp8yCBUXDUsqXHydKAQAgnTh4m1YFdFRmXw3f1DNLAQ/jVe5mEfd9Iu7J3rrEQG+nx5VZI5FNW
	v7ato+JEx4GpvIYQG7/E//hxzRrGGt7Eayo0i0sfJ+Boeap1a3qPMd5Co5BUmzbCQyXkkZNn8rs
	sKvhHjYhN2pBKiLcnNgNuIUME4cs5JErCrKEJrSo3abIY8qd0ZKXdC8kvog/J91UKdOIYGD6wZK
	xSQ9bVb8eVVvxj0aL1a4OW8ohpcYUnr0wFIXnv9nB+q7+TB5Z5sCaj+VB6hXRMkLtk6elRqxXZL
	j5yN1wgoJDgUrKju2PXqRR20iEYZyBfvv715J1ac0mx+dpIUz7DGMsPJCL5wAL2r+LbOVnoZ2/6
	D+gBTSP7iyhhcODBj/cS6+gvvZuEh4T+EI52NtLwje36278U4CqJL+U69s+zXYSo1rybXbfeHT2
	Gqqnh4DXJeR0Vv4lFDsXzFWMREnuenoLex/qiFsib6n8wekpWkp7DUQNAFTf80gYrK1h+w==
X-Received: by 2002:a05:7300:1c95:b0:385:8851:fa4a with SMTP id 5a478bee46e88-385885211c2mr33894469eec.6.1796076198403;
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28885641eec.27.2026.11.30.14.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	co+86678873d3803945@bugs.sh,
	co+9a1ebd50dd939705@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH 0/2] HID: bpf: fix stale device_event buffer reuse
Date: Mon, 30 Nov 2026 15:03:13 -0700
Message-ID: <20261130220315.659533-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

hdev->bpf.device_data is allocated once, sized from the report descriptor
parsed at that moment, and then reused: hid_bpf_allocate_event_data()
returns early whenever the pointer is already set.  If the buffer
outlives the descriptor it was sized for, the next probe binds with a
larger descriptor and dispatch_hid_bpf_device_event() copies a full
report into the stale buffer.

Two paths leave such a buffer behind:

 1/2  hid_connect()'s "no listeners" exit returns without freeing the
      buffer it just allocated (KASAN slab-out-of-bounds write of 1024
      bytes into kmalloc-64).  The leak was also pointed out by the
      sashiko review in [1].

 2/2  hid_bpf_reg() allocates for an unbound device, whose report enums
      are empty, so the buffer is ZERO_SIZE_PTR with allocated_data 0
      (NULL-pointer write at 0x10).

Both are reachable from userspace with a uhid device and HID-BPF
struct_ops programs using ->hid_rdesc_fixup and ->hid_device_event.
Each patch was tested against its own reproducer on a KASAN kernel: the
crash fires without the patch and does not with it.

These fix the buffer lifetime and are independent of the pending
change that bounds the memcpy() itself [2]; that one is still needed
for uhid reports larger than the descriptor allows.

[1] https://lore.kernel.org/all/20260908202056.698371F00A3A@smtp.kernel.org/
[2] https://lore.kernel.org/all/20261102112630.53400-1-alon@botanica.software/

Xiang Mei (2):
  HID: core: release the HID-BPF event buffer on hid_connect()'s
    no-listeners exit
  HID: bpf: don't allocate the event buffer for an unbound device

 drivers/hid/bpf/hid_bpf_struct_ops.c | 2 +-
 drivers/hid/hid-core.c               | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

-- 
2.43.0

