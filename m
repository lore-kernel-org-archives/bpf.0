Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438421;
	b=IAutcLue9XyFFnOQLVBpuRrM59wqc+ayYn6X8th5+tKATB1CgciwwVzKZKpAix4KBs4E
	 qeGKXupjXbnRQj+TGwGRl/OGDdArINdO1GGm8vKIG0J7mzWzD9IXH2LejMjiiP4Cv1UCC
	 2F2dmbCX8xJsfLu2u/TD7yHfg6vU38Oodm6VF0Q+d1kJzFhBV6mqEHn5plfvMGbS9y96b
	 8mWg+D0PNCNlKD4yIht+ETxXcGq/MiD7Cw+JHNzalHpVkjJ5XlB5tffDq97dk3wI2vNS+
	 nCCOqR/uzegPhUr0uzmTq8sx7TVyfcsf6avuD1FAwtVSRQqgKHB4lRYRmlfRjhvj8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438421;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OQDAQDE4FVFfCr7rNgYKlNZkTXUC2vrg7ET+ea7VDNM=;
	b=5tYmQmUThiPzuSHq0Lb7NqE7OpivfOMFc5pQzmpmPnN4XCeeRgGIGRbGbzefnXBZX3fa
	 l6AP48KT4QpmTEGSlmG7OcIRJosdA60nNbqnhntbmVk9rqsJqZe/ucn/hU9nuxkOUEz1I
	 LovFRVL+58v9OsZOF5c6ipTioc0njkqqOAQS7mJMh5eKBAuCiclRluaAt2R//QLJUN9/a
	 pYqtFHu9gNOdh85IDwIL0VZDprs7eEACcd2hNjnM8GjhqxUJ/CelhxYgWjciuU2mCZJyS
	 /VVE6a+wP+QeeIDXG1Szsnl3GgVuvCImL3ClQdAZrkyqP8D0wD5s9SoXe1LNHh8Prfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XM1K8MY9;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76A27606A31F;
	Mon, 28 Dec 2026 06:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XM1K8MY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=XM1K8MY9lI4jwdL0DdjV3uGJPbvwOH+uvqO9l/bvd9WXpMYAp/ZfvAxI2YzNdfjgM+J6ng4NKi/dw
	 eNjhay0PZf7NSfjXFK1bGkMWPp2KRCrmTzqTsAUdLpB5N8bqWwEy/zKDd4hBc1mzmYci/fGakCaoyg
	 6fxBHCgaF9EAmh3M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b31fe0f780-1657a;
	Mon, 28 Dec 2026 14:13:35 +0800 (CST)
X-RM-TRANSID:2ee86b31fe0f780-1657a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b31fdfb84a-63a0e;
	Mon, 28 Dec 2026 14:13:35 +0800 (CST)
X-RM-TRANSID:2ee96b31fdfb84a-63a0e
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v6 3/3] virtio_net: keep the XDP program across suspend
Date: Sun, 27 Dec 2026 22:13:07 -0800
Message-ID: <20261228061315.14533-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-289931@kernel.org>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com> <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-289931@kernel.org>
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

> [Severity: High]
> Can recreating the virtqueues in virtnet_setup_vqs() cause a heap
> out-of-bounds write into rq->xsk_buffs on resume?

[ ... ]

> When the fill queue has more entries than the shrunk ring size,
> xp_alloc_new_from_fq() writes xdp_buff pointers past the end of
> rq->xsk_buffs.

Yes, I can reproduce it: with the RX ring reduced to 64 before the bind,
KASAN reports a slab-out-of-bounds write in xp_alloc_batch() on resume.

Please don't apply this patch. v7 will only have the MAC and VLAN patches,
and I will rework this one separately.

> [Severity: Medium]
> Can removing the bpf_prog_put() loop here leak vi->max_queue_pairs
> references to the attached bpf_prog on virtnet_remove()?

> [Severity: Medium]
> Can dropping rtnl_lock() before err_destroy_pools race free_unused_bufs()
> with virtnet_xsk_pool_disable()?

Both look right from the code, I have not reproduced them. The rework will
cover them.

> [Severity: Medium]
> Does zeroing vi->sq[i].intr_coal here break the invariant with
> vi->sq[i].napi.weight on devices with VIRTIO_NET_F_VQ_NOTF_COAL?

This is not new: without the patch, resume allocates zeroed queues and
sets the same weight. Restoring the coalescing settings is a separate fix.

I will look at the other points in the rework too.

pw-bot: cr


