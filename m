Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814194;
	b=Bt3YUZOFCJXScnszI5qw+Q4UK5N9LOVpJEQ1ZZN/gdPZ5IACIpfwriDz/byfSVODgb58
	 LbHa2ml/VHNhtNQS6Krm1hiChymA3+fHNufYAr9iBC99I1e2/xAlWVrAp6zhnhjx6ENuh
	 D5bKM+5WsKbpR0D/efbXUZ5HHVgYA9GxEJ9Iz0lJ5cqv9jEe9uTJCxdHrqRMQ+s6LURgU
	 Q8PV+KHKZjr/KyZFbNBFRyRXWbD8p7rTBfExXWHI1O8JJ99mbx/7+mYytV9MvPabVSC5O
	 pY2sHd5jfLFwSh1fEL/pL2kyYMBzB4By8khb1k/eh3S/GvYuvOttbPnqz4Jte8LEBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814194;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	b=YRcPHZIO3wB+GGADQKuc5WBqN2EHkArQ+wxGhZdIPEOGPdrOyshf+TSvHmEzhRw0SonA
	 jhLWNF8hp1JkVcAeBSIf0Vy9hJdMPO92FVy6jRkMBsnBkJjTn7hl1rdzREvb9B7bSrSq2
	 TzyVqLUgeL1RgeaEowkVmM6Fwx7kMEKojT2foUhIpyRHMtJMLDgSETr+G78KSq8Ny0bhN
	 jpk6guWBu7Pb3vNr8m7FURRub/EQdMqZ+pSDBsOq+sFpxc9OSH2yAEPlTV0QP6HSJZZHJ
	 HtsmSKiT3eouPrObY3wEo92vP5yRCk+XA+4juE0mxbQskSs4GMYIJB/bvw6rlzst/pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P51Thyp0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8009606A336
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8009606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P51Thyp0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814193;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rQMzpAQYz9P8yjRYZ8iw2iS19pbil9ZzjresxkvZnJw=;
	b=P51Thyp0tBCiUOmIpENfMuZth87yfsVOMyXOQSyPFomYoSJWI2bFWH+qyR7NgIgdZBkRjd
	5GmegP9CghxKdF8i9LR/enqaIWB5YSPkEiF+zyuLdAypuxiSCqbTIXJwjmVOR/W+6X0wr3
	3mo9/Qe2xdZZ8yj8SzpsfXDW9Yw1gfU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-111-oRwTcmyLOLa2NGQhGZ_nWw-1; Wed,
 9 Dec 2026 11:03:09 +0000
X-MC-Unique: oRwTcmyLOLa2NGQhGZ_nWw-1
X-Mimecast-MFC-AGG-ID: oRwTcmyLOLa2NGQhGZ_nWw_1796814186
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AFF4E1831375;
	Wed,  9 Dec 2026 11:03:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B7A1C19560B4;
	Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	aleksander.lobakin@intel.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	henry.w.tieman@intel.com,
	anirudh.venkataramanan@intel.com,
	michal.swiatkowski@linux.intel.com,
	jbrandeb@kernel.org,
	preethi.banala@intel.com,
	kiran.patil@intel.com,
	dan.nowlin@intel.com,
	stephen@networkplumber.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	alexander.nowlin@intel.com,
	aleksandr.loktionov@intel.com,
	ivecera@redhat.com
Subject: Re: [PATCH net v2 03/10] ice: stop the LAN Tx queues when ice_vsi_open() fails
Date: Wed,  9 Dec 2026 12:02:40 +0100
Message-ID: <20261209110246.1130521-2-poros@redhat.com>
In-Reply-To: <179676855916.3148.3638883000079068740@kernel.org>
References: <20261207102028.1027184-4-poros@redhat.com> <179676855916.3148.3638883000079068740@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Tue, 08 Dec 2026 22:22:39 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does ice_vsi_open_ctrl() need the same fix? It runs the same
> ice_vsi_cfg_lan() -> ice_vsi_req_irq_msix() sequence, and both of its
> failure paths still skip stopping the Tx queue:

Both ice_vsi_open_ctrl() and ice_up() return from a failure after
ice_vsi_cfg_lan() without stopping the Tx queues, and this patch does
not touch either. With a forced failure in ice_up() on E810 the next
open fails with "Failed to set LAN Tx queue context" on the parent
kernel and with the series alike. I will send that as a follow-up.

> [Severity: High]

[...]

> The ice_down() call on this label was already there before this patch, but
> the new unwind now depends on it. Could err_up_complete undo only what was
> actually done (stop the Rx and Tx rings, free the IRQs, free the rings)
> instead of calling ice_down() on NAPIs that were never enabled?

The label called ice_down() before the patch, so a failing
ice_vsi_start_all_rx_rings() ends in the same napi_disable() with and
without it. With that failure forced on E810, ip link set up never
returns on the parent kernel and with the series alike. Unwinding
ice_up_complete() by hand is a fix of its own and I will send it on top
of this one.

