Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432767;
	b=a7nEka5Qjs9bFNaU3Hzo5ot/YDUI/Fi6K9b4SwC0p/Db7/Z1wg+1NIbvpHxgLavvNWzC
	 4mEohe99/x5IlmK7+npOEqqBxWEQxtOd1JvK2R5RgdMjEJ/+rugIQZECiMxl/YysfKGgt
	 zrK7hnJDnxXL5/O10m5pxfHGLjvT5sG5hIGY5NP8QDNIVMOCbMejzz+EyuMqLliTuxB37
	 MpOLwAyxbal0gnvYFB/b0L0t02cavFlfKvjMSNuDdNPyOCX0ihwkAe2oH1cKI9n0Vuzxl
	 z04LFSb4ZM0ueVVtTB2Nb2vgnHttdNixtKLc4AVUpVOQxrImvS/gcIqr+9aXGhLvuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432767;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PstGLcW8dCyifM1W/XCt7hGnvV3THmHlFG7Nx/RDTzk=;
	b=fKtcpV8+gC8S57aBsY1JsiOBmUBZwFm/iYUCMYIE9nCUB7Z/nLScE8HlLYRC9PdfW2YQ
	 uXBLYqEczksDTZlBphESLaofpGY7YASJCBqnwOu8vdEtPAqpvYH9Ya0hdu+J3H9ribkz7
	 hZL0wUY73ILIfY6DLGPMbh8aGatsA+225l5XOMd0m2EYGrCRpuk6Biikre/uG4a/EyYRc
	 7viQjdziNHtmQHa74pmoJm0ktT6ZgE7eLMFL+9t8VNA5/pyaTMrEi/uMlG43c/HtWQ9EX
	 MVJu4idd9A3sNr99tUZaGtaXG+3do8vCVf0fErPsnqxlVwFkHRtUMKxCosaDXfJy8uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YGSAXEl6;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3BDA606A322;
	Wed, 16 Dec 2026 14:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BDA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YGSAXEl6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YGSAXEl6zNKNUNWhNxOO7Kw+H4hvFNXwN4A42ycs7v0k7yphEUctJvxZM0QD3XR7dWq1jiqTrYhvx
	 CthspTu3cTnCjRGxO2aJfd5gRRzxeym5OHekxvrYSbzIh0zNR4x5eE0ellAqbX5rkm7A1egOWXj2H0
	 T5uE+HP3BGJEwsCo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b22a5b4c7e-b332c;
	Wed, 16 Dec 2026 22:52:36 +0800 (CST)
X-RM-TRANSID:2ee46b22a5b4c7e-b332c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b22a598019-8e990;
	Wed, 16 Dec 2026 22:52:36 +0800 (CST)
X-RM-TRANSID:2ee56b22a598019-8e990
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
Subject: Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
Date: Wed, 16 Dec 2026 06:52:06 -0800
Message-ID: <20261216145209.9812-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-270201@kernel.org>
References: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-270201@kernel.org>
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

On Tue, Dec 15, 2026 at 08:26:25AM +0000, sashiko-bot@kernel.org wrote:
> Does placing the 512-byte active_vlans bitmap here split hot RX fields across
> cachelines and introduce false sharing with cvq_lock?

Fair point. I'll move it to the end of struct virtnet_info if there is
a respin.

> Can this error check ever trigger when the control virtqueue fails?
>
> virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails;
> when virtnet_send_command() fails (for example if the CVQ is broken or the
> device rejects VIRTIO_NET_CTRL_VLAN_ADD), it logs a warning and returns 0.

Right, a failed CVQ command is warned about and ignored, as
ndo_vlan_rx_add_vid() already does. I'll drop the early return if there
is a respin.

> Can vi->active_vlans permanently retain deleted VLAN IDs when a VLAN is
> removed while the device is detached?

The device table already kept such a VID before this patch, as
ndo_vlan_rx_kill_vid() is not called while the device is detached. The
window is inside resume, while user space is still frozen.

None of these changes the behaviour this patch fixes, so I'd keep v3 as
is unless the maintainers prefer a v4.


