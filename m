Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746853;
	b=RX5Rr0wmSx+/FL3fFnce9AZxyoN/umMfsEYQnbkjNgtuFNhIAz1U45rboRFFoxV9HPus
	 gsO2k4y8O90X6IgbjcxNjR2wSkExgHtaDVpRKrUC8ZdOXKDWzFZ1ThxR14YRfUA2RPOQe
	 66VvDrYJARHGFghn+u7u+Jp2uvdu2bY7NWzzkoZBHGXR4bDYanYwHLzAnWbggz6Y+QX/o
	 qxhvGoe6CqI6RIspXtW0jqzoQvZd3AIQtsqQNESSqwU1uctQTgLgeAB/qfmVJZJ8rvy1p
	 eeBri39fYeuSuNID/4Op/NH+QhBMgR0+w8qLe83F88ZYLj/wsMcTocxseySbD3pwdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
	b=OOi7cyJTAOJqB9cw4cSlZkKuPNEWGqrZ/8MMw+CnaYCCnHGFhtbhxuj/lEldw47dMIfw
	 I9Rm1wEEKwGx0uMbMxajBvrhCelXxSXTdsS2naI8zacBGatEtgzj5QbACBi6Zg86yH3n6
	 slL91TUbtE7rfzHm2SB27JsCUDEJPVVDgDUGet+R8FqzdEMTrsXHJ1Q6M09JCOG6m2cny
	 auBwgJjSgH8o4DojkLlgr5p9Kn2kyMj3NYT+u2jHYOb+3HHO9xGb9St9ce4t5st+Uk3V6
	 mvJdXhXD7szhHHOdumE23LVvucSTPaChmSYwnWJj5kMNcuOY79VD6FcP2dka4t8T1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpbk2rhY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0220606A683
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 19:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0220606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpbk2rhY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5120312f8f.2
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 11:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746851; x=1799351651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=Kpbk2rhYHnx6RTOX5Qx8HGV/SjIw1fqwM/WCUflU9LLvWrjTqy7ZtxluxAwWPjYfkY
         qMfainkmqEjvhqOXWmvYXMWukX4TU70+/Ns/cAsGHOLUh+oCM8u7tkCDVDrCyuL22gw2
         OtH8+XhgxeJugbtJZkkW5M9XorJbmESDUgAxOynjXxGoqYebeat7BlgcnCoGjvX3bUvv
         naZVgFOl2klne8PnClxPePLf9alFqO6f93XYKf/OCVZGUPKfKlOlwpBG6Rvxgw4aNOCZ
         MYkDKGXt4Q+b19UkgT29be9Ee5QXvukzQZBQoKCvHCHnlI8MqPLDZEckbawUuhl4767+
         Kxmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746851; x=1799351651;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=tXHXkg7IYSn/Y/az3Z/2COxf96HKWAj0K0Rt7bypykmiPIjK+Lt/byMqpAVzZsMJ++
         dcW9D1TKrrF+AxNRH/A2UwU+qFWl/F5Mwz8cTVl5OhbU8Wy/shHH4fwM3QzBu0WdJh4Q
         +UZny40d9JoI2lm3nO7hqnER2VgMfl1j64XnWUR4QXMgEkeuFg3vNgATIOxSjkMegJtr
         P/N7odtnOLvHn/PFA8YHWClIE9mhBeiA9khI8giLmn2Er/o+MkHwY3YaUKgu4unk8P5p
         Q+DklDV9EtYHmFrx48S0pY2JGFMkS6xjWPRCV2cxNRa37q/Up9C4kWirlZkpiidTsHST
         TynA==
X-Forwarded-Encrypted: i=1; AL+hErG+nPPzXca39zS11F0c6WIP/hV4M/ORa/H72wmx2ESWZPwTikQ6Y6Yqlv2d4wL4VmPhMRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrZT9mxZ4N49ngY6y4cWuL/wAsnosj0x2meTe5ws4ZYkv+Lqep
	vc5JBK2lVe32hD0OuAqa3yomG3Wbyn3UbR+gF0x7kbYVaQnZ7Rj9euF/
X-Gm-Gg: AZFdTZdugHZE6OWRYtcj4fHKzLrX8MkHzMJC1Wi09HV1JVsBKojYUtoXnY8Q6qeNy8h
	SdPfEVRktnQEP2fuFxrQcDQdeYJiAr2OcANciVK3BVWa9RYMFNG/lvky7JY7vr+hm47ixCmDsvz
	+YIpT8NS5dHYooYN8l5ivGDPynn/tOUz2M3FAzP/90+wQ923RY6I8KpQi4H2oyxmPjiPvuoLfJu
	KjDd8HaBuyJg/DkzqbQ87/65ST4xehWm17g0AJfVaWDVEdWxM0WYuacZS8fbMQgC6lvOmLf9dQP
	wrvczM2pqIu3Sl01nPwJC1TSD3zkOQInJnQ1GgHUtnTWQqKyuabJUVuCg6I0qTKb44pY2UFHOxi
	QQrrU4UoANViVlirow+gGXWVWg3GUSnhlgZxcaQc8sVksBcxSSlZXANgtdI6eoN/mSIJD0KXlZH
	6gou8TmHcnOQFxBPGAIWSDVsfoJPKk1qGdDv3XqlfpqEFKWFyiKv698Hqo0zoZtU2D3TcVo4uD5
	LT2gIqPXyjYP2L/jBvcKD8WtC1v7q7znX1xybN3Ly+h0dbuXLbqVsgRLhKOCS0OLi+slpZkYq/O
	5cGBfU+uaq8gjR7QCOerd3OTpp164vWKqXHTXt7k2J2OmIzPURu2FKFQD6+SJI6SMceICUM=
X-Received: by 2002:a05:6000:2601:b0:4f1:440d:fb96 with SMTP id ffacd0b85a97d-4f1440dfc96mr41826466f8f.44.1798746851141;
        Thu, 31 Dec 2026 11:54:11 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:10 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 0/3] virtio_net: fix XDP send queue selection
Date: Thu, 31 Dec 2026 22:51:51 +0300
Message-ID: <20261231195354.463712-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Fixes for XDP using the wrong send queues.

Patch 1 makes changing the number of queues work for devices that offer
VIRTIO_NET_F_RSS but not VIRTIO_NET_F_MQ, instead of silently doing
nothing. Patch 2 gives the XDP queues back on suspend. Patch 3 fixes an
out of bounds access when there are not enough queues for XDP. It relies
on xdp_queue_pairs being right, so patches 1 and 2 should be backported
with it.

Changes in v3:
- Patch 1: fix the root cause in virtnet_set_queues(), so that ethtool -L
  works as well
- Patch 2: new
- Patch 3: no code change
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

  virtio_net: set the number of queues without VIRTIO_NET_F_MQ
  virtio_net: release the XDP queues on suspend
  virtio_net: fix out-of-bounds send queue index for XDP

