Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746878;
	b=FT3gO7rjyzh50aftWUHmAm0LbAkD3fMdzxJTzQGImq+QuYs8j0NYfgjN8CWghPVKcyDh
	 miYbbLdHax+tP+HB6wDGbiVLSOwm53GQSuMHmYPY3phUCR2hbQUjIL/FaWA+qc5oM6pW4
	 Blgl4287+pMGrGnAz2dU5NgXJ2x3e4Icgliiax2P6Wlf9Yppn3GahiE73z2/Vs9bjSR7T
	 uecZRW+/PyCIqid5nZinKrZMQkzd2k+F3KIUR3DYTcIijNLMkzoqLCFuShsatP1aT3C07
	 JdPtYGIjIFp0C4eqoSRZaqJkn7iA/LH3hnReWiQ4gDQFBgK6g/tCtNd0qYlArKn0NFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
	b=1tdIf9BAv4Fq5+t1WWMiFC5YQSZmRx4tcH9EGNpBbiu2PX7s2cet/czd+my/lIGW6Fn/
	 ip7Hy4Nf2oVp2QGkMrrUdnXE+9tjoK/6KXY4Cdi8giH8zMXCs7Ymv4o35JNYcg1NoyXbq
	 RQbTqo1Elt9GCFOYI4YR6ERDZjUJUslTj8tNwjsssmf4+yV1yi73DDJAaWn5T1p1tqbVs
	 LzCGDn06BOxGGMtFA6Eq6PFVxNWlFvAnMeU6ShPtb852tW8FtZLfhXddktFDFWHQuxw/U
	 Fs97tBEN85o1dD+GaT9emp3/zhze7Fjlhns72C/PDECKeTKwyiKgJ9Eyu70WQr6yZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D43606A684
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 19:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D43606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5365737f8f.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 11:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746876; x=1799351676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=ZFiOL8s34HK6qb/23Pzz9ud8HThraeLY8TAdA6eazNHkdFjZuivTxL6Dvfr2QcRy2J
         AkwZxjYikvVgo+sXRs1JcoW8SU3guE5vc8LdHmqIwgbD6bG8fu5wJsZrkbMxyVYv3sU2
         HVo1SXohkRZDhD5ylUv0SdwPSlZ6XC2Z5s6wWOt8n21IqNnB1QHgKpFMhLGqtZv4BMRM
         vuow86RZ7oUf9Oxz1Rh3B9AHWfq8ugUQJjuI5O9sSRrApiiAf0uVKxx1IDNVQ5Y8hVpX
         MFgR2hA2wCtBhdoUDka+cT+c2JrWojpSwpTfDicN5MBKJfgXMd/Gbf1I/AHIpPSzVBdK
         zRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746876; x=1799351676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=disFRaQQUbIL8lGf0WPNLThnfuI5O8ApSnJUnuOJ9qWcCFUO0SNEoPYO7BuAcJijBF
         F/gpcyN8JWj02/WbHR8rGzy48W2FuRB4XawkPvZZjld5v0iQ8qkxPCZfBz6rVMTiODvG
         hEObaMq5gBlYszpI9VL+d4SmZaVJswOXrZMWoQwJNwxrcqTFPdvAiJlU0ZNzTucGJMY8
         9n0ULyay6n/HxBjKFhsbSbnVFXYuKK3Iu4q6ZZph6fJKNCtQJJEC7QL941ywUUJA70cP
         nSLdMwtAp7Ge1dmb4OKvJp6jrKWytSUlC9cZLlAeW9l5eSCZxmPv6GFTYVMzNUfwdDRm
         lt4Q==
X-Forwarded-Encrypted: i=1; AL+hErEiryQAPYcFQoUiiXevtKMMpSPVg815gZcbsJbbEo2hLWlIaNouZWY3ru1jKwXCi4isGQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmzamWj4IfdX63LY85kGKvOjFejQdQwh/9q0tQhqknIaRF5ccD
	KNv5l1Joquc00U91YltXYTUKzXXYkzluJwcjmM6rUIjL/dfOEcuHUaia
X-Gm-Gg: AZFdTZdDs3sbb0w4v/qvZV1JGfGIrLRB+PQL2WDe2LOhgApMc5BZtx3VACU2Eq1Y/RK
	Cw+7bcBe/+0Ka6aUvJErTfI2y0lHqJJA2Wo2Nlu5H9lB9c78A5lWz0ubyHnEGU/XMq3mMq9Gnpj
	EtdIcetpNQ+C+R97P4NFIBfjy6jX2GHiDQdjEdSks7ey3XOPO8D5f2ok1RRre7oaV+oQ1nftlUd
	EptLN0SJMRHNhYKtplzcZKBWIw2S6GId02cP0XOVdyDM1ok57kPIoZAeM60JW04UsNgN40vViNw
	9Dj6a5H9LO1poPmitS4/QeP+mQUFTw52fLSIqM9ZIotqmMfbxyomAKV2B/lkTFf2YOH1xFnJTTO
	k73ydZ1kB1WSUFqeUipGm5An4L0RCboKZjHddnqvsUoOm8eKYVr10TC1YuE88y88IjmfeDNUFO7
	VV791PUIMc3MjWe6yei/wUvRVoD1vH/b+o3K82vgqdWv4+kBpc/gDqlFzJ9sNHCQwCWIN2mCmDD
	jevVthOiHqCHlwkmLFe9LouZq9qjWwzDmAagYYZWbUo24o7tu9n4iPg0RpJJ6LE7L1I9trBuaGQ
	wfBmlfKxnQhILvy+Gsu4qQnTPZl/ECwgFxBrDdnjYeX7zN4V
X-Received: by 2002:a05:6000:288c:b0:4f1:5aa3:fa82 with SMTP id ffacd0b85a97d-4f15aa3fc28mr31952423f8f.7.1798746876021;
        Thu, 31 Dec 2026 11:54:36 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:35 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 2/3] virtio_net: release the XDP queues on suspend
Date: Thu, 31 Dec 2026 22:51:53 +0300
Message-ID: <20261231195354.463712-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnet_freeze() drops the XDP programs but keeps xdp_queue_pairs,
xdp_enabled and the XDP queues in curr_queue_pairs. After resume, ethtool
can set the number of queues again because no program is loaded, and
xdp_queue_pairs then covers regular send queues. They are not cleaned from
NAPI and stall. When XDP is attached again, the next patch would also make
it use them without the tx lock.

Give the XDP queues back together with the programs.

Found by Sashiko. Tested in QEMU with 2 CPUs: attach XDP, suspend with
pm_test=devices, resume, "ethtool -L eth0 combined 2", attach XDP again
and send traffic. The netdev watchdog fires without this patch and stays
quiet with it.

Fixes: 672aafd5d88a ("virtio_net: add dedicated XDP transmit queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v3.

 drivers/net/virtio_net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cca422128a..c7341a817c 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -7315,6 +7315,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);
 
+	/* The XDP programs are gone, so give their queues back */
+	rtnl_lock();
+	vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+	vi->xdp_queue_pairs = 0;
+	vi->xdp_enabled = false;
+	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
+	rtnl_unlock();
+
 	return 0;
 }
 
-- 
2.43.0

