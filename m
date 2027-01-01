Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832804;
	b=oc2rbE6Imoc+gPVvkhWtTyCyuogZV8L8DOHQsMbzPaZ2i3KrvDQu35gD1m6FWtdMRBN+
	 WfZpU7qbL6XLRq6CcVvFXJZEOZ9Jm1BD1/vuE/JGWIV1WmwUPQ1knuVz/tBImEBnMg9X+
	 tR8w34/ZjrkBsrseKzjmSwE/OurMyIVNEVNVGFLQt6G3yyqvhUbY38ZskZHJ3MjapASXf
	 C408e8GyaUgmDceWtD1aEfXL4W4nmOS5z77GzlLpEXryNVFTfjmLfAz3wkFzboEoxAr6q
	 acRB3MySvDfe9vpfCDUbVT8F9aXAvsYWFhk7Fnu547kSjr906QZv2dr4/RJxvENoR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
	b=IxMDf0annd5UXr9z9AOJfJiZ7JQUIEsQ7nCBdpzzBTYBGtO7HOGfvG5xFcBF3wiBUMOb
	 xluUxYYR6hTiet+mD/n3O1fmZpC8E1gHoitIfkgyEuLYzPfq88AjFkyDY2LAsC5+MmTj8
	 0/KTWer1aJaXpOlwhwUjoV5Z2QO9NvM3wffbLCfqV1wozAifYRGi/28YaYmcnESBvFQhr
	 TR5bEX7OZ8/zVFHbsT9P370BpQHdf8z3c+qYw1f6LO/HGqUfp6Shm38xpCqQ+YHsixstt
	 xu2oyGfzXmduEofGNGFzDO/zHZHjARLHaF9KtuHJp7sYj2BsBV806quge7pTqc4iSHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6F5606A684
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6F5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c9d325d1so6461410e87.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832802; x=1799437602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=rdklXVUoc0XRY7Lbi7TxbS8fRHm7Nuh3BXg1tLEHNciI4+esOxi9mvFprxgEZdE9hA
         NT4M7l+hwEsUUspOlf+PaJDWKyhSJUuXfph9pakFdNzxI/YOCCuBr5U1ssJIZnMv+4/Q
         k4X32SK+6XMQC6mvXsu/uyoxFNPIZR7JaMMk2Fl5U4LqL6jL/VO4KYuxV/Avi5pa/3T6
         xtmR/niNTSJarZfUagFSZEd4NJMh7l6X+zRWum1U+jeQH0HPI369sJ6L8D4h2fC+YF1C
         uoejfrAc+tE8vGQRpAVdHMGsd3lsq87/gRjtvU0ag0jsa5IpO4ZWo+SHVfL9GvKECtCh
         /YZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832802; x=1799437602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=bqqOqc3yprNLS9DJdqhJ2DyNp5tJHxl+pFpxBAJ3XySErQeggqHqlKjaowpcUpD5l8
         c7pQcZIy0TZAOhPDfPS7FQLlUbdcafaW+RlAqkd+owzuHpt8mcdSLB8d+WtKRyikSwrg
         b27rTHooFJ7AbkJWHXWm2pB8kCAWwOfYAfWKuPqGcWgtQCVnb5JdpORvF3OCAe7YKBjv
         SSQtozJKh0Z0Fe76MTAIZKwPjyAQxfn2fJdxrg2GfyL6ju9u7gaEQZ1nNAqJA8f9ud9V
         rTHarxOy4tI5DaWL4B8eVTYfxFSuOJDZFXP9gFah0D6d4TLB2m6TpxVfjx4xgXnRrO9E
         znrw==
X-Forwarded-Encrypted: i=1; AL+hErFunNK3j1MwKyc6XhNSd5yfk4EcUK8wdrN3OF6R5zQGKWa2J5DjRgb+zDsLt06nNMXVX3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbU0D7e/4UaTICjNpRqJHcHPSfZB9/oFIo4U/nJuRxav/EuGh5
	fbPiOEAvdaz2iu94oKhXL3zrD2NBSkTJK+AwPBkw7z0lfvwuO/b3E0P+
X-Gm-Gg: AZFdTZclAcz2W6gY8tABpvZNCmIyHsaLAOIWtt8grdDHOGXcSDaZhVX9RiErY96SIhd
	KWYV1yd9OPRUr+NDIWor1mOsM4yqeOf9otS4XLzoWUge1qxQn2Roy41fsI2D63LcxUblaVLngTM
	Escu+bxqmJIsuu9zKLUWTrXtWunLI0w/Po0LFcfvyDciwWeyVwpyvtDsF020MkWs1I28KK7nXzG
	pV+t3Kdx+9RBnLNbz/9nnv5NnYfqk5XHaU/QGlV5x5vUzAneKQoaNFmKYb7ohs1eMTgQ6cllrqx
	z304KMIXXA2/H6+mW6eq69pu1OtWvYofEGWCqBKSp8SVBl3q4noJJKi/fslXytmomKOT1zN8sqQ
	Q5FnKyrUHkqcudFLgjBZ6r2B7+Kee94wv/dmYM5f0nFlpxZlJlc8Wgs6mvnA0S2s8dlwBQxtRpf
	TgGFZy52sCdYOuXoTOqL3n3uPJglF7C9KQXd8m2urHFC4a4C4CE+ZuF1M90ZnqzEU8UXTuE6lfV
	j4lGc9BxJ3vNG5ctIy3tLEo1VHXhaw1z4g7f/Alx3Bx93U8Lkrpzh5BzvYPUADYZJfMoT0rGUQl
	tGOdzf2YGOXNnm37kwYofYztjRrPYuRjt1rNEfQ8Ry6d/qpzJY8mates+v3/Kxs7n2CHXyVoaWx
	RQBEqa4r1JCWGdBB5CVdBwacYMEV4i/zDUZ3EziYV9LK6WfjQP4Rto4xYbJjmDUwAE7M=
X-Received: by 2002:a05:6512:110f:b0:5c5:51ef:285b with SMTP id 2adb3069b0e04-5c5a3ae519cmr7253480e87.4.1798832801597;
        Fri, 01 Jan 2027 11:46:41 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:39 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 0/8] tun: add AF_XDP TX zerocopy support for tap
Date: Fri,  1 Jan 2027 21:45:30 +0200
Message-ID: <20270101194538.934666-1-janislacis06@gmail.com>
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

This series implements AF_XDP zerocopy support for the tap driver. Some
inspiration was taken from an old patch (and comments on it) by
Yunjian Wang <wangyunjian@huawei.com>.
Link to the patch:
    https://lore.kernel.org/netdev/1709118356-133960-1-git-send-email-wangyunjian@huawei.com/

Performance testing was done on an AMD Ryzen 5 5600X host running
Linux 7.4.0-rc7+ and QEMU 8.2.2. The guest ran Linux 6.8.0-155-generic
with two vCPUs and a single virtio_net queue pair.

The host ran xdpsock with the following flags:

    `xdpsock --txonly -i <IFACE> -s {64|512|1024} -b <BATCH_SIZE>
                -N {-z|-c} -d 13`

The guest ran `xdp-bench <IFACE> drop` to measure pure
throughput.

For single-packet batches, zerocopy improves throughput by up to 278%.
For batch sizes of 32 and above, the improvement ranges from 28% to 44%.

Zerocopy throughput remains relatively insensitive to batch size
across all tested packet sizes.

Full benchmark result table in Mpps:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 3.02 | +266% | 0.79 | 2.97 | +278% | 0.76 | 2.86 | +277% |
|     8 | 2.03 | 3.00 |  +48% | 1.88 | 2.96 |  +57% | 1.70 | 2.85 |  +67% |
|    16 | 2.09 | 2.97 |  +42% | 2.06 | 2.96 |  +44% | 1.93 | 2.85 |  +48% |
|    32 | 2.20 | 2.96 |  +35% | 2.13 | 2.95 |  +39% | 2.00 | 2.86 |  +43% |
|    64 | 2.22 | 2.88 |  +30% | 2.12 | 2.96 |  +39% | 2.00 | 2.85 |  +43% |
|   128 | 2.17 | 2.77 |  +28% | 2.13 | 2.96 |  +39% | 1.99 | 2.86 |  +44% |
|   256 | 2.16 | 2.95 |  +36% | 2.13 | 2.97 |  +39% | 2.00 | 2.86 |  +43% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Janis Edvarts Lacis (8):
  xsk: remove DMA requirement on xsk_pool
  net: add NETDEV_XSK_POOL_DISABLE notification
  tun: prepare for xdp descriptors in the ring
  tun: add XSK descriptor consumption and completion
  tun: add XSK pool management
  tun: retry XSK TX when ring space becomes available
  vhost_net: drop xdp descriptors on pool disable
  tun: advertise XSK zerocopy

 drivers/net/tun.c         | 434 +++++++++++++++++++++++++++++++++++++-
 drivers/vhost/net.c       |  81 ++++++-
 include/linux/if_tun.h    |  50 ++++-
 include/linux/netdevice.h |   1 +
 net/core/dev.c            |   2 +-
 net/core/lock_debug.c     |   1 +
 net/xdp/xsk_buff_pool.c   |   7 -
 7 files changed, 559 insertions(+), 17 deletions(-)

-- 
2.43.0

