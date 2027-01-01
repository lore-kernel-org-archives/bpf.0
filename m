Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832829;
	b=ngeiga+2P/nrxm9i4BVbbnJu5Yn80sVV8v7IgWrkUPEsAOF2bCCP4J4tby4OIp9riAKn
	 w6ii5Ns6qJ7bSmEChQl50mEHxjwx38tuPB5MLJKyhNle64hkaATgecsqitK034bO14aQ1
	 gE5sjDWU4TorcEXhbINErz7pDimz02K8RO9vgzpzYo0BUkOUQCCFoxyRk3B2+ql9qZqLE
	 oJIgtImfbw4WT301Loh26K3xVL206+av1tcx5pdpyOZEpJZQyeW/mf02Fj8MeD6fGUqY4
	 CCiLvn/UzH7iJrvoA0AhSx/ruK5zgjba1o6p2x2A+eIT2oXeBpfEDzXbrIV6YnAuVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
	b=CYmYMDjwBv4OzrR2/jk3u/6qpGTtEYNTak77ibdLytqsK+q57QF3Z10VhwqzBtQlhH+h
	 FkI6c2xi3xqePT0XJdsZw3ihybHLiEX55jOHsw1o6a8kDsEiS/XzVfm9/hbbSboDb5+uP
	 WD63XaM127g+oezC6PMaUbPGBJFx5OBX0Q/8SpLgPSnHmMHX6+3xqso+k66eUJw+RDP/J
	 Imv60dyfge39Mw87GofbXubixjrDQkpGLISfFG6X+2lUNt0rSBOkFnq0LTym3789+84mE
	 fD4uDzJzNyFKLsWQD2dYWQzvVa7uXM9+vPdpRMganXFqvkct/CG8015NMRA+OLuV5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ5se0LM;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EDA606A69D
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EDA606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ5se0LM
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so6321081e87.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832828; x=1799437628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=lQ5se0LMhMhHSjFEZfaOBhC8K3Pkw8ZgxrUXUAQ0yyRRm4H+n3TyskNuhJvvxhTaOv
         n2PrJngrJ4WSCMDcVUq6xuLOhjKRsfd9iAWP5DF3gFNqMhoQMcl+DZv17qoGp1oHO+xF
         CJe6+byEcPaqbFXdKKlbfys0jyxXAfZw0CDX98G10SkIaWi2zmeTPfJQWAyovDVanpjG
         RAG0EI+xWsGrwTKBDDW1t0kVLN9fGy5ghAekjuP8sc+Qp+S+bj/RZJbITXh1sELuBhcs
         F6zzb8CKj4oHJp/vKT21AoM8JkZnpR2neAqro1qaV+ud6Qf7+H/wBD4SQKZJVBkJIBMN
         E1AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832828; x=1799437628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=nP1VVKTZKl6klYoLQ8/XNAvslXrFaWRjzB4kNW3OrsyrfV9Cmy46LXC54Ics1Ff37v
         0ljfKxzCxMwOMRxdUci5GG0u9WXHgLlEKP4mZNsRrwmR8dKi6ZgV1212nCcBenwNp/4z
         8ELyRae+P3uWQux4lpu/SL/8M25a2/1D1UTWSy42AWMT0+8nbh0msxP/N/QttogZrtZm
         fpzzIefcQqZdbiBScK5KhYbbUplZtECVBEOqamphZGpeItcsvf4Xlr27hmb4Y5znUiYD
         MI32bis+zCQWSjmGzmzpJuIV/f/sVGuXP8VCFPtVpdYoqQ5G0LbLHXCdnuIQYF0i++Eb
         FeQg==
X-Forwarded-Encrypted: i=1; AL+hErHhD40quz6eO8hdPXCz+5wcj4WF25lVwdzjxy/ZAn4daDQ8qbCUcX0h2AQBa72pTOaK5O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDJ4x2/vNa9hlulyCGmTA2UnP+ZKsx4QnFaeq2UvPXM4QA51Dp
	ZLSH4mc9XO0U4ZuMfFOkYafLA2HXTO8QkZqgE/pmNTIYH0Ry2hFrtTS5
X-Gm-Gg: AZFdTZdajAYmwvFax5oK22SzlMXQAsaR/Qs66Rfv+euU3d6PdmuFkKfXjUcfERjlvf7
	gtAXFkz1cPFxdDQhwpDcycLfZBhlDzC0OAWq13BIWjr3VJ+HrnMzEscmlb8zzGDinoo8ObwK8Xx
	9YAlC5k46nPzqa1pi0WMi5BR42lMvC9bfWK3nZpCi2hCSKrge9ymKe8+XZI+86yWbEOEncf7yBU
	zCXB/Yt+5QtL0DuBkxyOhOeoiMiuuJeJjltS+dFZDBSmpy0j/w6znCyIJ2psks2qd6wCKZoQ3YZ
	AhGpJU+N1Da8FVe94Jb9LcgVmxWSbRk/npI0H+lkekHpR6Wa7pZZpLVkAhhV5R2tj18P6RGMnwm
	opRmEdMgc5xorli8Kp5fwhG3uu/BDak+NC9fbyQiMD0qiRXCNh6DTl57lzgGr7BH23Wke7+phYR
	NNzLh414E8YzhPqa1iKMDGs6gae66TOs8zChpnKlm5w+4i2+BO91XqPzhXEtsIEEryAOhJXo6Su
	SPHVSw7PfANINvVeNWmdqJ0RTyjDklQbw1dIzkbsnk1pnrh/oD7E+Obf01J4VewDNwrGD6q3evK
	w3wMmGoEkeeGTsESrUBc9xpX2QH5z9baBlVlU6EHOTSJtYpzNd7F10SYA++ULawFzTktIJgbVw0
	D/vdghclgGy1kcEykloGmG8ZpMRKyrR4Q/vhXN9UkfLHDzf8Zz7tRMdPGks0PNajaHoQ=
X-Received: by 2002:a05:6512:68d:b0:5c3:5fb0:8511 with SMTP id 2adb3069b0e04-5c5a401388cmr9961109e87.60.1798832827537;
        Fri, 01 Jan 2027 11:47:07 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:06 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 7/8] vhost_net: drop xdp descriptors on pool disable
Date: Fri,  1 Jan 2027 21:45:37 +0200
Message-ID: <20270101194538.934666-8-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

vhost_net batches entries from the tap TX ring into its private RX
queue. Draining the tap ring alone therefore leaves vhost_net with
pointers to descriptors that may outlive their backing XSK pool.

On NETDEV_XSK_POOL_DISABLE, ask tun which ring is being drained via
tun_xsk_get_teardown_ring(). Recheck the ring under the mutex in case the
backend changed, then remove cached XDP descriptors while preserving
the order of the remaining entries.

Keep each instance on the list until its queues have been stopped,
as stopping a queue may return descriptors to the tap ring.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/vhost/net.c | 74 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 16c708fc0618..d86354a80115 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -147,8 +147,13 @@ struct vhost_net {
 	bool tx_flush;
 	/* Private page frag cache */
 	struct page_frag_cache pf_cache;
+	/* Entry in vhost_net_list */
+	struct list_head node;
 };
 
+static LIST_HEAD(vhost_net_list);
+static DEFINE_MUTEX(vhost_net_list_lock);
+
 static unsigned vhost_net_zcopy_mask __read_mostly;
 
 static void *vhost_net_buf_get_ptr(struct vhost_net_buf *rxq)
@@ -1401,6 +1406,10 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 	f->private_data = n;
 	page_frag_cache_init(&n->pf_cache);
 
+	mutex_lock(&vhost_net_list_lock);
+	list_add(&n->node, &vhost_net_list);
+	mutex_unlock(&vhost_net_list_lock);
+
 	return 0;
 }
 
@@ -1451,6 +1460,10 @@ static int vhost_net_release(struct inode *inode, struct file *f)
 	struct socket *rx_sock;
 
 	vhost_net_stop(n, &tx_sock, &rx_sock);
+	/* Only after the stop, which can put descriptors back into the ring */
+	mutex_lock(&vhost_net_list_lock);
+	list_del(&n->node);
+	mutex_unlock(&vhost_net_list_lock);
 	vhost_net_flush(n);
 	vhost_dev_stop(&n->dev);
 	vhost_dev_cleanup(&n->dev, true);
@@ -1894,6 +1907,54 @@ static struct miscdevice vhost_net_misc = {
 	.fops = &vhost_net_fops,
 };
 
+static void vhost_net_drop_xdp_descs(struct vhost_net_virtqueue *nvq,
+				     struct ptr_ring *ring)
+{
+	struct vhost_net_buf *rxq = &nvq->rxq;
+	int i, tail;
+
+	mutex_lock(&nvq->vq.mutex);
+	/* The backend may have changed since the lockless check */
+	if (nvq->rx_ring == ring) {
+		tail = rxq->head;
+		for (i = rxq->head; i < rxq->tail; i++)
+			if (!tun_is_xdp_desc(rxq->queue[i]))
+				rxq->queue[tail++] = rxq->queue[i];
+		rxq->tail = tail;
+	}
+	mutex_unlock(&nvq->vq.mutex);
+}
+
+static int vhost_net_netdev_event(struct notifier_block *nb,
+				  unsigned long event, void *ptr)
+{
+	struct ptr_ring *target_ring;
+	struct vhost_net *n;
+
+	if (event != NETDEV_XSK_POOL_DISABLE)
+		return NOTIFY_DONE;
+
+	target_ring = tun_xsk_get_teardown_ring(netdev_notifier_info_to_dev(ptr));
+	if (!target_ring)
+		return NOTIFY_DONE;
+
+	mutex_lock(&vhost_net_list_lock);
+	list_for_each_entry(n, &vhost_net_list, node) {
+		struct vhost_net_virtqueue *nvq;
+
+		nvq = &n->vqs[VHOST_NET_VQ_RX];
+		if (nvq->rx_ring == target_ring)
+			vhost_net_drop_xdp_descs(nvq, target_ring);
+	}
+	mutex_unlock(&vhost_net_list_lock);
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block vhost_net_notifier = {
+	.notifier_call = vhost_net_netdev_event,
+};
+
 static int __init vhost_net_init(void)
 {
 	int rc;
@@ -1903,10 +1964,20 @@ static int __init vhost_net_init(void)
 
 	net_zcopy_register(UBUF_TYPE_VHOST, vhost_zerocopy_complete);
 
+	rc = register_netdevice_notifier(&vhost_net_notifier);
+	if (rc)
+		goto err_zcopy;
+
 	rc = misc_register(&vhost_net_misc);
 	if (rc)
-		net_zcopy_register(UBUF_TYPE_VHOST, NULL);
+		goto err_notifier;
 
+	return 0;
+
+err_notifier:
+	unregister_netdevice_notifier(&vhost_net_notifier);
+err_zcopy:
+	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 	return rc;
 }
 module_init(vhost_net_init);
@@ -1914,6 +1985,7 @@ module_init(vhost_net_init);
 static void __exit vhost_net_exit(void)
 {
 	misc_deregister(&vhost_net_misc);
+	unregister_netdevice_notifier(&vhost_net_notifier);
 	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 }
 module_exit(vhost_net_exit);
-- 
2.43.0

