Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232199;
	b=aZv1408YUlH8bH+LmcFSVzLkJqP86fgI0rFzTdqnqXkttw1Hr429XSCIzpHVBtADDkkC
	 RcgHyVq4Su0n3Kh5VHbJSGEbwlbmZ8HO7cll93V4rwDihI+9bo9Xg6XGuvhxmtO0SF6pR
	 x2P8mt3sef78DG5ncMjMbJF5LRoe344gLHvRvqH4FpP/XM6wHE65nPAmgM+VBKJX9OJn8
	 9cIItm0D8K160h8sW/xDd45SvUljBX2+zaqgxYzcz3YrdUYevxl65I72cpOlVRpx6SzV9
	 rwK43sLhBfyzDEocdbkPkUn78r3KMLe5HpMZfWpe/b9U5Y8Kn8V6wqFyBaQMiSUByrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232199;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ReWEkgjNUkTshNJMQNI8y6rB8VsKYN5gIZ5tmla0JJ8=;
	b=Phd/h07rXyaZkiVsAnks0PqHIKO9+VBMTrxcHHiOx7fh0KqXTo+MlHRetaXKimmz4sm0
	 bd1c/TspufTWu0O8uGOFsDGldRlsXiX0RxTsFJlbGcQSJm24nn8QgTqmjigVlBOxgMubS
	 QrdOiVDQ8T5zSF/dViQFrcqwpTEDrUMnqtrujAJZoUI9w5nfsnzadqJF3EX4jlOLpXETf
	 Y5UTB64Aq/+OR8CM+xpjRTA6Y1cZsxmU8wPw/2A8mgKsC2FzDmNtAxUr+SJoNqwjvnbwL
	 DzKWCufXsvVUsNGgpJwyg9uctV+P1x3bsGeQGtnTkCQUKQeB2rNeZjN7QjnCCOLOrhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IrP3Cvv+;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB8C5606A31D;
	Mon, 14 Dec 2026 07:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IrP3Cvv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=IrP3Cvv+KoxM/WIr5f6DeH8XOYk89rxYE6zrRxcr3BgEkND/1GygPOcuMp/aPGUZBd2RDSMd+IzLL
	 R9L52ZJ3nENd1/YVwk+3UROkRAhzanBI6TfYwKWxNMtUKcehsG+n7A7LvZ86w6fIqgbisg0suNr3gr
	 4ZV69DHoRt34mq1E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1f963d374-35884;
	Mon, 14 Dec 2026 15:09:50 +0800 (CST)
X-RM-TRANSID:2ee26b1f963d374-35884
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1f962925b-22429;
	Mon, 14 Dec 2026 15:09:50 +0800 (CST)
X-RM-TRANSID:2ee76b1f962925b-22429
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
Subject: Re: [PATCH net v2 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sun, 13 Dec 2026 23:09:26 -0800
Message-ID: <20261214070929.42151-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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

Sashiko's review of patches 2 and 3 is right: the VLAN push does
nothing when 8021q.ko is not loaded, e.g. on a VLAN-filtering bridge
port (reproduced), and the kept XDP program leaks on some restore
failures. I'll send v3.

pw-bot: cr


