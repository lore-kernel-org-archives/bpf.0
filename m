Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566679;
	b=RryJySEEfQE+rIyv4LIiUrPNFdzKjowynh6ZQimyAZaMiKhBC6SAK4v9gvbkGNoL2PYw
	 jICilZnVrwUoVIHOTlltGsPDIomfxKhZ6vLEV7sRbakbyvorjP7QijiKDA5weCf6lP2eD
	 f+9ljlQ+lp8RV4qvKzSIc/0IuFRtbdHa1P1LpuSbOyCnH/vMMZuPacwXeCjpKnixjPS0g
	 Xg8x10zQ/sSJlVqQchxzFjIzNvSmlBa0lZi/G69La8NydkpAnbr6L/QrRC76RJoxQX5fd
	 WjJL305EExjM4XjXFkIRXx1wuY6lq7QGLWg7wGaIr7i95nlSa16sFENC9IOlOCk2q1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
	b=1b9wKB5GKRrsZ2DHBMVL4DPjS4TmMDtXJPqjygp9HfPZEgQ3JTtFv/LyJB3rtuVsK3Jw
	 l5vWliLtQKj6WNFrCKVxDB9jgl9lGPv1TzgwqoCm7ucbs0CUxVLMUOlOJ9T3htLaKusy9
	 VNI2zuPvBcPz1XMUHPHTHjjRhvOJ/efKzSCvI/z6XUX6coG2IHrNYgU4F+pq+gEUcoFLf
	 +tkMPFiou9UBzPMiUuoNwwJhH0Ey1Lh+q9AVTEKfXDo5zrZqJ21FXzNY9rrJP71eqxd2x
	 UAM1cznxnOtcGAlZsEZXbnfPSQbASp4Y5iQcvZlomBiyqFb2SvD1Zre2HvGuESLNUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh3Z5b5U;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC666606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC666606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh3Z5b5U
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so60054685e9.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566677; x=1799171477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=jh3Z5b5Urc0BTuINhCJTNQ2go5CNVn1Lx9Oe+DU2PzPYsIFGErJUbq0jeAmomPsWlo
         W5/5vl8SPBFooGQbQ7pfwpPgWZgFuvkWTDxVkJIivDOcq5Fa4ND4z1h/r4sE0dRZPBsT
         Q/Iv6jbjN/cYza+t/YFb+/H1Z3ZiPR35CU/95w800lmEmfXSn31XgbqUtGnGJV4Hn8+n
         g6F7NULlcerApRqlbn0A1kyPeEgxni75rPQgQEGq5xAGup/GVmfQu6mbmBJf5xcMybsA
         rr6rinUjBy9XfLdCPtNwycCCSKkdtOGG5wpQvE/NGHLDIRYGHJ8s0aK+Q6Jm62A9gFYS
         lhVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566677; x=1799171477;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=WnrQ9dGoJzkELpEYGKPki1r1eS5FeS1H5fOgZJDtA0ppaoC6BOCVcAktDDNfT9ori9
         KHhDBV7Gr9u06aapkjzMO4H/b9Heeqf8WBz5sNnfou6bbHHHzNsUgL0vhJMDM/C9+5a+
         4G+pfBb8NRLcyYbt1au3dRF1c0qLR3MJNXY2EfGXg+qtq8/k6wRNYYQAOX3KRMIiov1M
         gD5GqECddCMjJFSkpdfQIRXc2viiRLewE1Oe7vOxY6UCrgoHOAIfNVwTTFRXPefvftK1
         pprTEkf3NwjLIJKs/LI3MwZMw7RRd+Vedl43zxOkq6pdx9lw+qEBQX1D0WLaGHQ4ZzG9
         Epmw==
X-Forwarded-Encrypted: i=1; AL+hErHr55bl6NaSb/r1jaP/hBzqd2L7HGFpeuRs321EriobLqqI9zFMFrONuIiVVdN2d79QXBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1M6gtjKd/65fqmF5VRFR9NiT2L3WC23K1Iv48sY3e/cpueDPX
	g1Oq+MzaO8MicO+pHw9JACCXwI/J0wL/l7gDhVpMXitrmZ64YXihOIrV
X-Gm-Gg: AZFdTZfsav6zA/t/p+r3XH50HxLl4zSyudqAaTM67SSSe3ib/gqRDjsKGvQOctPHfOZ
	lW+1KkUCCJ8gdajWmZ1ooGGQQoXqxmPo5/SFPjdHJ/e8eO4k05DeBdTk8+3L6mNLBzuaRgLrWOq
	oXvlkbhSx91AdSuu+N4FICeWWHBTTDY7cvo1jBPkQCDlRbQjA/T/Uah+xIn2m/SgSpHAlGMTzwB
	LHAQUImgnWGeMTmNmpWq5nF8CkcVs3Ul3iIuTf9gzFCJujrivwxTBOt0JGlCljShJ3hdHedz5sZ
	MqXqMI19v19x+8HGj1ePuME2EYEQAkydpdFTymdgHqTHATxy8290Cma6pCbrjoRg9CfvHQcIa9f
	pJvzWPQQvPtvd9ZMqeVVbAOtK5dOxAWWMyD898Pafetlgi16h71usQcc0VVgnLbDEm2wU8XyrOT
	B1NfR0nSETfxHB5olt/rXVyezCcmhYHoViLuaphGns9Asyqhfv3Yv1tdJI0w2P8tOEUpkPFzbKN
	SkJDNTo7wfLJnBz+/gNJUvqBhplhDeC4PjWfk+16vflHCI6cm/EVtiUlAT+yilQ31T3AzeqeNyt
	Je1IjLe+XRLLotIy6qR6N3pWCVdo1pupihwNeIfKIWn1yFo7CI8fz+QFEtGUkPsgyp/ZDQ==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr273219125e9.14.1798566676986;
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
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
Subject: [PATCH net v2 0/2] virtio_net: fix XDP send queue selection
Date: Tue, 29 Dec 2026 20:47:52 +0300
Message-ID: <20261229175058.577998-1-omermetekaya0@gmail.com>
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

Patch 1 stops virtio_net from counting dedicated XDP queues on devices
that offer VIRTIO_NET_F_RSS without VIRTIO_NET_F_MQ, where queues cannot
be added. Patch 2 is the v1 fix, which depends on that count being right.

Changes in v2:
- New patch 1, for the RSS without MQ case (Jiaming Fan)

  virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ
  virtio_net: fix out-of-bounds send queue index for XDP

