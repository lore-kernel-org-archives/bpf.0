Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019331;
	b=dgWU5NagREZFX5qXtjqe8SjEP/RLiw2g8wVXNb8jInmSu+Tu6Z6zRgaUGwp5yJPEaH94
	 fKJQA0lQRqxGrIblLXclZ3BuK01clbluI3n3Iydo9/BS+SL1ReMpG9vNVHIl4OsNqVisK
	 djXk+K41gl2lyBEuS0Z1XbUYkQYSblkwzFNTWNaYj89TavFW3+sWiXrF3UwzyIkcYGqQW
	 uzc6YtfPYn+iLsvenzZsYjpbTGxzJD9mKNVauBSA4DoBJCpsdb+3q2EoduyPGPxtwQIBz
	 CXq1St3+ifuelfIzZZ1VlAOD5N1/ZygU5iLl24AZgceEUA6NDUCTpW+2HiFdde6omOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019331;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5Suka1pymGg+mzhS0nGZkE8GlRqgxHgSLLBWDH0zFCY=;
	b=nLknU2UcAs4tcF7vrq3HLUNHk4CtzCxYsc4qC+me+vZYOW7Bs2903NCcdyzMSgG/jid1
	 AYgLzjiwYVzbGCcErBCgXmnKxxiKoe9+VI7honSBlBP31zHk9+jNcQ5j53BijhC0Lnhey
	 i3V6UnPf7CcnaeNsYUTGZ8dOR5f3gu7S+J8t9xn9/niTzfQ65XGrfltmw3iChMStkgpdp
	 NFCDj/R+R3qP9ALoVV+z9SOcz4RyP/mpZ0fUeJyWd5XqCw+qmB4dZLjTcp8WVdBFBKduW
	 /G1DrSiMF/TbM7Hox3oCW0qki+d+SLJpHlQ57n2FDFgaZKHPGOzTJh4aqm2p1HQOFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=k6cWkSh+;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7F10606A31A;
	Wed, 23 Dec 2026 09:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=k6cWkSh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=k6cWkSh+SQ9LmqTycZkXbBu+/jFpciD0WjuEXUKPIlt+2TKIRsoQ8GXzc18SXoJSBjgkJNLsKNX/Z
	 EWEVl6Z8dTrp2sbNgjcCGDfoxrvCeRkmShp9qi75cmFWIAw1UyA8CEVz5XtBjEDQ2FKBPGzHSmJMDF
	 p+OxcnCdvArIbpDg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b2b98ff284-8ccef;
	Wed, 23 Dec 2026 17:48:49 +0800 (CST)
X-RM-TRANSID:2ee26b2b98ff284-8ccef
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b2b98f82a5-808cf;
	Wed, 23 Dec 2026 17:48:48 +0800 (CST)
X-RM-TRANSID:2eea6b2b98f82a5-808cf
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
Subject: Re: [PATCH net v4 2/3] virtio_net: restore the VLAN filter table on resume
Date: Wed, 23 Dec 2026 01:48:39 -0800
Message-ID: <20261223094841.5899-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-281650@kernel.org>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com> <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-281650@kernel.org>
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
> Can embedding this 512-byte bitmap in struct virtnet_info push the
> alloc_netdev_mqs() allocation past PAGE_SIZE and break RSS DMA?

[ ... ]

> Allocating active_vlans via bitmap_zalloc() when VIRTIO_NET_F_CTRL_VLAN is
> negotiated avoids growing netdev_priv() past PAGE_SIZE, and moving
> rss_trailer to a kmalloc buffer like commit 12e571693837 ("virtio_net:
> split out ctrl buffer") did for vi->ctrl removes the underlying hazard.

Done in v5: active_vlans is allocated at probe when VIRTIO_NET_F_CTRL_VLAN
is negotiated, so struct virtnet_info does not grow. Moving rss_trailer out
is a separate, pre-existing issue and is left for another patch.

> [Severity: Low]
> Should virtnet_restore_vlans() stop looping if vi->cvq is broken or
> allocation fails?

[ ... ]

> Allocating _vid once before the loop and breaking out on -ENOMEM or
> virtqueue_is_broken(vi->cvq) would avoid the repeated allocations and
> warning storm.

Done in v5: the buffer is allocated once and the loop stops when the
control queue is broken.


