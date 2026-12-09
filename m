Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815213;
	b=OcH47F8IFrf4bU/0ADy3788MXoiqaqK0i9aDzXQBdZNwFPgt33ilocrlrTqoMmjIVpFR
	 DuTyHcNEBFKCvVGg+C8cVHiEpksZxUNbrC4T29u1TDbTZui+j/Uqw/WE+zAwmCNxbQnMt
	 pWWXlOn1rl8N2pAc2H1eVJViWtdMCyEfaNih552rPrM0Z/WGC6bO8QD11N/pGV5nKbWNF
	 yu3LUjRv4j7nlB5zAnUlG0fwi+vVKdLeOH1N32JV6Usozr8DLRQtA4nkUEXH9G9taLWNI
	 JtC14gxlJME+LyeSYK9Z5VOFEh94RqB6ueyxltsY32P27gAAvsRGBmMtTGxDdcmH81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=H62j1i0K3bwWd8ur1cW5g6lz4SpCJh1/snOetIUNNEtLEeqmCn0F+OLsn9UqefUTQboL
	 Oi+njZV8vfO4F6yF7ggB3fwBcdvFr6nH3GU8s6vVl7ongHnX6ORDj74+w9E0V8Wuy8dRY
	 ZHFALL4lqYt7mx4HXH6kk4TFIjGS/BpWwgkOv7/Pky1KUtRNJnGwD45pb0hIoSHssb4F6
	 JfdMHJEbM9KROuC8oet1RqPSPy0CaqBGPy5+pka8UAt43CWjzsvoTsksSG43Qf4IxcUlc
	 Bv5A6Lkv3M8NvYu+u2iYj5yclChEEJ7E0HO9Mqr79BE216i/5VJM5D+HSJxNbcreW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmE8g2Nz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C632C606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C632C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmE8g2Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=bmE8g2NzYcNy4xX9BFgeNn4JX4x4j4xDdD2a4+8EmsZYwXsNOEJrYwX8mypLMz7N+Vmdes
	o3kkRSrT6HYXAiTZWkUExqvftB2qgSwOFdTUDhVJlMH6T7vCtuBrPCi9oGaJBpZDp4zXhh
	DhwIqB0bZoXTvcqWwXfXsDYhu9zN0aY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-bxEIxYuXPvWyfY2dirHDVA-1; Wed,
 9 Dec 2026 11:20:08 +0000
X-MC-Unique: bxEIxYuXPvWyfY2dirHDVA-1
X-Mimecast-MFC-AGG-ID: bxEIxYuXPvWyfY2dirHDVA_1796815207
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66A09193DE25;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 17E01195605E;
	Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before tearing down the main VSI
Date: Wed,  9 Dec 2026 12:19:56 +0100
Message-ID: <20261209111958.1145471-4-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256174@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-10-poros@redhat.com> <sashiko-outbox-256174@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling ice_setup_mc_magic_wake() before ice_unload() allow
> ice_set_mac_address() to overwrite the firmware WoL flags?

Without the patch the function returns before it sends anything, for
every port. If the Manage MAC Write that bonding triggers on
unregistration drops MC_MAG_EN again, that port ends up where all ports
are today. It is not worse than before.

> While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
> reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),

ice_suspend() calls it with the netdev registered and without RTNL too.
The read of dev_addr and of wol_ena is the same there.

> Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
> and before ice_decfg_netdev() frees vsi->netdev would avoid both the
> NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

Both are inside ice_unload(), which devlink reload uses as well, so that
means splitting it. I would rather not do that in a fix. The bonding
case can be handled on top.

