Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432766;
	b=zWAHDtkfvhkcwSq4Rn7pQ0I3jwx+/qPWf3B2zjXM82p1Mq7EQM/3DPrLLesNKhE+iunR
	 y9LkO0QfO3x/HYRCQiPYlPJGKmtUTo2KoTRE8iR5N7Fs+xMKMhEMiSBiqdkjfVUcyms3v
	 bjqtM0vTGJDIrsquxAB1/0FqJujLJKBbosV/gCpkkiaCDXlf721QAHBMO2J6ddLSqv+Z/
	 Kf9Ewa2cPEsgvLugpNaAuw9Sc35lLC7ggDA9/uXwULSWGlqjustTPocgDPU3ZyxM7LxRP
	 HMs3tXT1lm6q3yFqgs5cTJdFdcgzKcAwDs90JXE0ESfdnuTBH9r2/K0t+uvX1aIxQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432766;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pyVbClbREeWTetw3WclPEe4M5nAqiywzsGDFpGgqc1g=;
	b=b4aiZryM8v9b44Ya3QhOt57lkYrB3xCUiXVoleTDXni6j7KtjjRletaZqjLzezPaVaRz
	 PRGJdnSbNY/R3mTXiGtGyAKcjPUwXDJroFkGP1RnYDeQ0fwdufv7nxJBaYip/ddqlaWWw
	 Ue9NYh7gH2CLwGoUyHqoYqqLPhI9/zAA2GWFjAo6c723zzFfJdH24oFYEmEbTQhfBQG2A
	 /ee1YuU1eXzUv/LoJIwxxjY0MEQqS2+7N20jT81a0TKD/jFUpd5AZFcRFrATNAei3DDWY
	 OetFx0DDEkteenrlkFcS6/e270UfUv+hVmNd8R5yPPcASUoFDJ04z0XL+eOW6Vltzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=F2t342hF;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D92A0606A320;
	Wed, 16 Dec 2026 14:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=F2t342hF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=F2t342hFIgPt/DaXN6vA3cuFb0RKn/m+FwXC1XC6ZJfVc//9NotK2JWKqlhRTFV++8a/18vmSRVJ9
	 5KeeSNrdSdzkn28zu6DCz2CRVz++uLPKAvtAbgsIKUI1HOxrjV4Y0zcRtBE3vZzE75IzyFej6BRebd
	 /lp4tTo2vd4fA2qw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b22a5b456c-136eb;
	Wed, 16 Dec 2026 22:52:40 +0800 (CST)
X-RM-TRANSID:2ee76b22a5b456c-136eb
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b22a5b604e-8e9c6;
	Wed, 16 Dec 2026 22:52:40 +0800 (CST)
X-RM-TRANSID:2ee56b22a5b604e-8e9c6
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
Date: Wed, 16 Dec 2026 06:52:36 -0800
Message-ID: <20261216145238.10339-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-270202@kernel.org>
References: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-270202@kernel.org>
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

Most of these need an XDP attach or detach while the device is frozen.
Freeze and restore only run during system sleep, after user space has
been frozen and before it is thawed, so that needs a link release that
was already queued on a work item when the system went to sleep.

On Tue, Dec 15, 2026 at 08:26:29AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] virtio_net: restore error paths drop XDP without resetting
>   driver XDP state
> - [Medium] virtio_net: virtnet_xdp_set() frozen_xdp_prog guard allows
>   UAF on freed queues

The queues were already freed in these states before this patch: after
a failed restore, or while suspended with no program kept. A failed
restore also leaves the device unusable anyway.

> - [Medium] virtio_net: virtnet_restore_up() enables XDP before
>   virtnet_set_queues()

The device is attached and opened before virtnet_set_queues() too, so
normal TX has the same short window. This patch does not change the
order.

> - [Low] virtio_net: virtnet_restore_xdp() skips clearing guest offloads
>   after reset

This is part of the guest offloads not being sent again after a reset,
which predates this patch. I plan to fix that in a separate patch.

> - [Medium] virtio_net: virtnet_freeze() rtnl gap races xdp detach with
>   virtnet_xdp_xmit()
> - [Medium] virtio_net: RTNL gap in virtnet_restore_up() deadlocks
>   napi_disable()

These need that detach from a work item during system sleep. If the
maintainers want them closed, I can clear the queues' program under the
same rtnl section in v4.


