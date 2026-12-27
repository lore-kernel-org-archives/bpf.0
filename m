Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337204;
	b=w/EexzRHo+TTAuWmiXg+EjnNnzmGlx8kvCC0bcnEabY2BSvN4VUCV5hWsdAIcYjpjNln
	 Ty3t+/S5xbC/jDZ304YjUBy9EXH2i5hHdI/pHNN5MfTZPfY2SpSLbcakeaqn1K2hbBs8L
	 awCNc84XzxZIW0zgdu1Mc2P+aQgtSSyY1pl8UehZZpN/TiqSfTsTi4gzKV/EwCUbrDSni
	 KLcEc7kYc6CXt4ejkRcBL5oBGMjsEOCNkAB4lDutUQW8Beo7QVdtlCQYS3SBO3IYJUsFw
	 mntFXyFH8fTpLxo2v2ZW0wHO3k2e/MPAgxxLj5HVcS/c/UwXfAWj/NhMxFFOavq99Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337204;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EzOsua4fil1Z0brBLNphV/shABe1hOHXwQqcp46dCOg=;
	b=bwm6nWGKmZRy5OksUCODKxtB9SSCtNPY4NFcFDyMljIBsTlK6S7nXsSKo9zdMxgfiOHj
	 GpM5KX8jTMXzi+lSHNe5DzLIAnvcEOgJiRqqxdOzLFd1FHMWpArS5azsXRQIiKyXgf9pE
	 vJ6fqKzSvq0Rwcz9I29nIcCLaXS2bcxtziLXSW2Z/KFkhhsUUeqplEBLfKymuWZNHjLQH
	 4gNp/AjBeuL7RDOPZNpf1t2YoOkyr5hXZZdoRrFpBhHCXgrzCo1Z5wuB7RlnwpYOJ03JL
	 wZgfTOdjQpG4k6neaxfzvHRUqpF8djvwvXNI6Fgm3wOdTmtZSOLvXZhxn3DKopxwLdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xBRbo2kj;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F486606A336;
	Sun, 27 Dec 2026 02:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F486606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xBRbo2kj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=xBRbo2kjyEjVOTCtjNwrzF9MxrlvA0p7/+RonpeONh093TZ+PwBlM5XkGzU/F3EsIy3cSnStO8v2H
	 vJIWG1PFvk0ewn4+Nu/v6Sert7423QDD3zIDTiKkWw19F9jUZ5bLlAcVkGiZgB9mabjRDH7bUeeh0x
	 QEq/2sitfQ/vZ+oM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b3072aa51d-39c39;
	Sun, 27 Dec 2026 10:06:34 +0800 (CST)
X-RM-TRANSID:2ee36b3072aa51d-39c39
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b3072a71e6-1bca2;
	Sun, 27 Dec 2026 10:06:34 +0800 (CST)
X-RM-TRANSID:2ee16b3072a71e6-1bca2
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v5 3/3] virtio_net: keep the XDP program across suspend
Date: Sat, 26 Dec 2026 18:06:30 -0800
Message-ID: <20261227020632.11576-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287142@kernel.org>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com> <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-287142@kernel.org>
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

> [Severity: Medium]
> Can weakly ordered CPUs reorder the loads in virtnet_xdp_xmit() ahead of
> the netif_device_present() check during resume?

[ ... ]

> That leads to a use-after-free during resume.

In v6 the queue arrays are no longer freed at suspend, so vi->rq and vi->sq
never change. For the virtqueue pointers in them, restore now calls
synchronize_net() before netif_device_attach(), so there is no barrier in
the hot path.

> [Severity: Low]
> Does this update to vi->curr_queue_pairs race with virtnet_set_affinity()
> during resume?

It can, but it takes an XDP detach in that short window, and only the IRQ
affinity and XPS hints would be off. I left it as it is.

> [Severity: High]
> Is a synchronize_net() missing after netif_device_detach() before
> remove_vq_common() tears down the virtqueues?

[ ... ]

> Calling synchronize_net() after netif_device_detach() in
> virtnet_freeze_down() would drain in-flight virtnet_ndo_xdp_xmit()
> callers before queue teardown.

Yes. My reply on v4 missed this case. Without this series, KASAN reports a
use-after-free in virtnet_xdp_xmit() when another interface redirects
traffic to the device during suspend. v6 adds the synchronize_net() and
passes 16 suspend cycles with the same traffic.

pw-bot: cr


