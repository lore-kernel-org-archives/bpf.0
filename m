Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185708;
	b=qczUPXs3i7CpVNcRMQkjRuRjJQGk3+xB7Luglxb/exO8A0I4X9p1Iqq7Ja4OsPtgqIxo
	 tJK4LPCpU5m+7qVi3kEsaCDSKfj0M0wzqzhAPejjde+J242mX63Z+f3AGmiXhTilq/Bj8
	 +QzflNGO2cvIdpIFWvhOo1IIHYPcA7ZU/ZaLWX8/HucyhVLwwQKNuU7NZuaROLmo13W4i
	 ASiotjzFAKH0E57utPbG7iLmMgRDRzysJhLBOuM2MG8bsuDoOrsyOQde/kWhYbwapgfUb
	 A42hHGH0dRK5bvblvEPq+VAAMe1r7H7rCM7HSTCe1hptc2lMViai+IndOyj7UxkI5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
	b=39mh8ZUUojMtQHgU0qU6Ef44XltyxCYs1IExnThzFYiirDsVOszLhKmK21hsMqC7hODV
	 7HtKfQlfDjdJNzXeGGGdI2uaits9ZEOqI4Psgv4M+CGU6NPGJ354eWI6T2TpQehWclKnZ
	 eL6TzQWnIVEmEmmZXb476Cp4YfFmQpauh9QB+7t3LAZ9jWQtWzaiSPL8oSPrsVb9TcYb5
	 TReGgNRoxTnCqzDpE2YCBYf9YVNaTWfcXaswPZo2l5oUTeGc3jaX8kjRUrJsu+hcnCLQ9
	 ShauoarpLGjrCJIipQGibU7gBTroywxqNkPmn9wInPLm+JUgwVsAW7gu0AKiZW3WtkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5lLszl2;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C1606A32E
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5lLszl2
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1127604b3a.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 10:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185708; x=1797790508; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=u5lLszl2QPXZC3StyqyDBL2JA2iEpIx3N+F9OcuiIrfE5Ya+hmQCrwkK8xiTTeoTyC
         U0W1UHJCOH75mDErG9zpraofRLMFW349miV1++BFsC3tYoXgGGFbjoFZyKhqdNDMMhIc
         RRAZjI/+0PNIKy5sdYms1pQgeLmgRk3+zjzYBX6OXLztGkUEQmG2aN0GF0tyugu6jzWp
         j1icirrpf+p4/dzG8nFv21Ft3jkwZ3DyiMIrjEgJsj/lYgJL5UmaMmPGQxn0VjGeDVSl
         CZB3pwNI+9x9qRXYi7fXETFySrdv31KHyN5BdNd7fAWzoMHVrQZZyVtvFONbdjDMRz7G
         bL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185708; x=1797790508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=aLee6qNzYJ3BNPBAzhGYzHWjqm9ZFzw/1rJwusfB4dx/Qd7aucAwRvGjjNt6Ld8/CN
         Oe2qBEVUilGObfKtBC6xRmrY5BX68lrjs9WzxmHMWlS5fO7rsPBGaiJa0AtLWxa6cRsw
         FvbLZfrKYzSPDc8SA+TRwH/VDmKnrR26ljF8pRm98CO0xoHyny7FXwfvWW1E35XSR4Dp
         GUxnfVgYMRw74zFuR1nwUIqSay5CDRpomK25JZzz4us+7Q7Cuvz98T8ToKz6QHUEmT+5
         ClHXHtqTwhTiZXnq+/1PMSR2eriKMR2dY4VMLvLJW6+Dyn2WM43qCZb8LLYEIVh19/o3
         KiOQ==
X-Forwarded-Encrypted: i=1; AL+hErEob4U5fLjSOnnPG6qZ7jnugIZNUlsV3nsNpowt4lGVIwo05OSTZrM6qLoXLgfBr79TMtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtY61piCvt0g5EjL9Kkv2fcF668qB9Vrx4Tu6fNmDLP3rg03wc
	sAhBKQLtvlXxOLvBco/XrjbnSEoHwDY7XpTYWpFoBqDaQi8Nwxjl26z0
X-Gm-Gg: AZFdTZdGlfaJxTXQ77uUpKtyGBcGykr09RJErk3YRnzqtNuw0+AIvqMoJsO6Y5pd2bK
	LnjmDBIMPJ0HQQ8j4xmwDp4d4ScagLNh9Y1LM77Z0KsqNESfbjR9sL8tY544zjIj5Fjljw3hd4F
	YOex+GvM5dENqOKfETUhU15NgqB9ZVPM6BZBKWQPtnZ7O8/M9wXb/fVq5OIPaWVPllpdzn88uHx
	G9ljPwHcuZlvcqMLmnUy8p9wYXTZXBzKznhTf5lGywFjLtnnIdTXgAgQbw1QNCv2hPLvzs7N8xk
	0Mz8AZ8TLPMy5FPoY4r3kfdbcZbUVgsO/bJDcJVJl8cZBCEObCEotvbjQLO5LdJG3B7kqRCl2Ag
	dRjGVHn59LigTSPJELTztCivyBZhTwUhEpMobn8IQ+Ux3OpKzVpjxOaYtONJBlhoMh9s9h7QtQy
	wd/a7ebRNS22yIIiIgcQEUAuJ+6HcMVPZSVtkLIyTj4I0kxSIF6fCktnRezq7hM0ZBtHJ8ykUMC
	wkiwRByP5NxFQDhuj4RoakdcRJotNoX8yuMguiqe5RwohYQBmJfWgntnGQjIMuwyN9zF4i4o2CI
	mWGdziOf8DYMqLdt5g4eqlIhrLShlknjCUUz8+Tp3coEYZS/8ywY++AnLM8dpEyMxU/wAQrREB2
	YKkKlWavQLOe5Y8vWpOa9emXPSj54xjXhhA==
X-Received: by 2002:a05:6a00:94d1:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e984407a26mr3167088b3a.43.1797185707685;
        Sun, 13 Dec 2026 10:15:07 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm1713870b3a.4.2026.12.13.10.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:15:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:15:06 +0000
Message-Id: <DNJT5VR71UO0.2HB75K6PL9N0P@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch> <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com> <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 06:48 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Go look at some drivers. Most don't actually work that way. They
> allocate buffers for the standard 1500MTU. If user space asks for 9K
> jumbo frames, they allocate new buffers based on that size and then
> free the old ones.

"Most don't"? Hmm.
There are 126 ndo_change_mtu() in drivers/net/ethernet.
When the netdev is up they:

  stop the device and start it again          ~60
  set the MTU and don't reallocate            ~45
  refuse                                      ~10
  allocate new buffers, then free the old     ~10

So it's only one out of ten... most??

> You are wasting a lot of memory if you always have
> 9K buffers on embedded systems which don't often actually use jumbo
> packets. Maybe in data centre class hardware you don't care, but that
> is a niche.

That's one driver, not the framework. bpf_nic doesn't pick the size of
rx buffers. The driver does.
bpf-igb is a minimal driver for selftests, so it has one size for any MTU.
It's a #define in igb.bpf.c. bpf-mlx5 packs many frames into one buffer.
An embedded driver can use 2K buffers and set max_mtu to match.
Swapping buffers at run time is a small addition to bpf_nic. It can come
with the first driver that needs it.

It's not a data center thing either. r8169 is in home PCs everywhere
and uses 16K per rx buffer with any MTU.

> You need to show your framework is generic.

It is generic. Two drivers with completely different rx buffers already
run on it. If you think it's not, point to the part of the design that
gets in the way.
