Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814222;
	b=QlWt9j+yCeFqx3ltoIKg6zlvBEh+bTK5V4rWOQWI4JniCvHLGRvpy2GX5RzBZ/KKHco1
	 lBHfhGf5MN5yTTOp12ZoH2hV+wEgGcQ1djnRkqNJ4xahjUzlmOuTb/67XSleaYVZcCB04
	 WVPOWhbchALwI2Z1Smeh19Su2RFdwzNJnP3y7PkCCgG4JFWYRZfp17ZWjeqqHbk34yVGQ
	 rop7yeUrhwTIPwZxid3Zbjfu3ic6yHJ6rfQ0oo8jbNLNYPFIlquzfX8xDadZPl9FyGihL
	 ULZ7Fkl+xEEKnZY9eRd7km5ehuHbc1TUqlsenYPWoUw+WLb8HBXClw/crmWmzWoeHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814222;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	b=PFw/3f6aMmGLdllhZRq098pl3YrJo7fI5thdk+HmuTbP0fFfR89YLgHBTndDlwPSEm6n
	 iChxYfBAHDN8DopL1nTSBIjbL2qw9JuItSA2u8TPJOj6A4+9XnPK54tAZ0v6Z3D/TJXi+
	 80OkKmaGzIZkdsuEVNr+KHMwZ+GkFezITYksAKPZ8QU6lx0RDukwQ3OkULxs5+huM6lsH
	 aTfq4QGmwx5cfRosEwHV84upY7vT7HvePNFuxRi0q+WaZDC7UuZE9Eg4AQHu68JukT0an
	 29ohDLk7S2ReHhJDj+SvWf04doUvCQOuYmA/BGHK1DIkLWRwxBvtjbbXSLb4HmpPbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K1TBVOrL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97FE606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K1TBVOrL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814221;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	b=K1TBVOrLd6kuB8kAWVYy8DCbSNNXe3jgKDQ0suHEuOT7YCEM7zeURoV/G76IVEnjak0g4F
	NMSSEkiIiZEJh++y4r+hA4p6CkHnfOwMdsKTjDZz1tWsV+wcgY7N98jhMGK9QugeYlnCLR
	/b6XjtL23Pi/ycdkwlfTBsBA65wzkz8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-1T78PAyePw2gQudgLDItIA-1; Wed,
 9 Dec 2026 11:03:36 +0000
X-MC-Unique: 1T78PAyePw2gQudgLDItIA-1
X-Mimecast-MFC-AGG-ID: 1T78PAyePw2gQudgLDItIA_1796814214
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B5BBA18009EB;
	Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F1F4719560AB;
	Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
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
	michal.swiatkowski@linux.intel.com,
	jbrandeb@kernel.org,
	stephen@networkplumber.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 00/10] ice: port missing i40e fixes
Date: Wed,  9 Dec 2026 12:02:44 +0100
Message-ID: <20261209110246.1130521-6-poros@redhat.com>
In-Reply-To: <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
References: <20261207102028.1027184-1-poros@redhat.com> <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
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

On Tue, 08 Dec 2026 15:58:06 +0100, Przemek Kitszel wrote:
> thank you very much!
> let us know if sashiko reports are strong enough to pursue next revision
> or not

One of them is. Patch 1 has to take rtnl_lock around
udp_tunnel_nic_reset_ntf(). utn->lock does not cover the lifetime of
utn, and kernels before v6.17 still have the ASSERT_RTNL() in that
function. I will send v3 with that, the Safe Mode check in the same
place and the label rename in patch 3.

The other reports of Medium severity and up describe problems that are
there without the series. I replied to each of them and will send the
fixes separately.

