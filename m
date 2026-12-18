Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=Rl3cYx2UdMHqN3NSb51+nSbLkVcbPnxTIf+N9f5jViIRkrYq7BhahhPrUf7PkCIGfGCF
	 /R7u+DBxS1BAWn+ltg4tCNW3QicxtKni2cHtPUHaFemVSjnfOKX74En8KzIjR3WCfg2T/
	 HS3UM/30igvU70einZRZBSaHwPvVT4hg+7tzqzetOx06mc2tCP9gliYGzv2ajQiw5TZS4
	 i8pqtEL5XzSId/ZpxNEaFJqHTFen3VdyI9/NWyqlfjMq+e1L1UOhWM7s+lGa3sl0vGuHR
	 /wm9Swh0q9qEzsaeHbqkxj7YCG8SYoLyfOfo2wrboFDgsOjg7Krl8dAsdc1z+vrsAqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=vi+dTOjd97dKenKjgqdViMGKOfc71CuNx6/AJ/W1wm9W+AZ1Czw/1op7uEuSrVIgEmQ0
	 Es5UdBoV5wRaGefEPb70MGwrTBm9kyBdt8K4XXtZroHLYQEevyeMQ4npicKXd99HjzPbo
	 3t1GJrR/VvDEjWTySXAWIIkfpI+DIuK3a1Yj0PJwKNSmRvz8ttdwf3eVRYCeCbaPVPDcZ
	 fI1TbpgukLvHzVt9gXy7dpcNu8Swb9swH2EqZjEan6EkY07f41txyda2vB2OU54BYsxZ2
	 gFrQc7eloXBzeA3ijLdlzk37cLxVm8eKAkwHWDw0mgHHaP1CEqS3vY9zrf1Dg0PS2Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E25606A68E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E25606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921e7e4b493so25382116d6.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=nxRyyUqaPKZyljf7k1KOLYQ+YlGP9CjNV01Z2e4ldA0s2vRNvt2JtGgPkyMwz7UfAv
         5N7yqxCVR6pIqXv51Wz+mLt2WtfSXRUOmEGgySh7jUOprL/znv+TUtUn4l+porXQ+n0g
         M88XYkhf8cAUUMqbX3OcuRECF8zVdyZ6sUmFIkqUJbGu+KMR2u1mlGiQyi+f0DTa4wJc
         OM1Od1QSXL23pu3EShAeOLwy2QKv2aqpnV+TVLhgern+eopTaiGA8J6dzRIZOnlzOR0I
         RXra7yj4n3AI+eBYokOZa6oIC1Sord1l/0iUTw6JbRz56kquD3447dP7LwnX5BbX8F8/
         AbOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=naH2949Nxh2bAeViPt0Io3r2FIY4xsV4pmKYgUiqjhw=;
        b=i9hW1EQYDilbuGlM0oBW6/DMr3V01uhIaRgn0R+f1ndOFz5j9GBf7gc4CMjrBql15Z
         b7p2VqoMYxb6cvSEfnM+tAh8D6p4QHfBu1FGTe6qH67bfjj+PpqDIE5ER0sWbh5IjPzL
         QIIUmO0ekRXcGKgWgsTd+tB5/RjRZ9UEe7E+sT+AD0bCSEThZA1wWdvzKsgRPWlU0sID
         zR1mt3q5zuySioECclqCBhRkLQ9PicXo4XdBSa4/sL8ocwxsCQysL7AMEdN2AKrnxw/Y
         aAwXXzaPdZ1A72E3EusKcQFW8N6oVcS72B5B7sC6YZ0uL4MDzQhL1yTWcPucER26Pyla
         54lQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=VbXdFgm2/M5aXE5UDh41IZSbSEzdvUUQnyYalq73xDY8iCagtNHWVjskhUrG0dEjaf
         0YqW5x1X5wHq39c2JiUA8PyCHGog3p6/64FKuHwOh/MsRDIPWszppZH9jA4VHPOfQPHF
         P8XzICGMQAqhWiu2HiwSA9kFQg5YrJPwjpicZhkvg7HKpf5965X2D/FsEl91cst985P9
         hRs5GcyK6su/C6b1laXcaJ0Jnzkse/YUmVlamOAaMzLebCmtKwJU17n6viGJRHxjBLxH
         ATZa9TvRqK4E41y75C2p+H7t9xmjJu2OuWwrlvA7O0KD1KVjhQyiWw4eO87BS1+iuYsL
         HUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=D9MLY2QlXGqHeGIINVbBe52EaHpAP+SXROdo3Xz/PgzwooGDodeODFoTJOBejU1MUd
         UxMvQa5RqI9awLG7UPTNiQIwdt4SiuxbMq/bo3rikP3X8z6oInjeCcPThsm69CcL1M/M
         MOtKbAXzVL95RMwE4HtvwL8ZDxi+RoEqEzSzqzVGGWGwrq6aNJ2FDmaWHwFADcC2/+7j
         4408qy1qgilwedbyPn5ZbZ9hPQz/Vn5C6P8eRCN4MMmOFUWrIvrBvKBKlki2U2xkAkAn
         7BAG9ufW861ARm4eDhuaqMZ+FK170vmL8oPMMDiolxPRwS5wCw+qzjvNmhgiyU2ZsJKu
         I61g==
X-Forwarded-Encrypted: i=1; AL+hErEATQHcdW3ik1P2wDL2atMWzI+M1JDx6787xlPVe6+wyV8MweTbnq5XG+kmsp+f5LURZhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfWUSOI2n3jRufh6/CqHxXNhFfBygPyx51WAokSnTlxbEFuzQh
	Co4oqKs5d1ccaVrHohkQi0cfSVlsokfDS0UkD6qjBOC5n/OW5z55xr5qXayVwmZ7Z79OFEBl9dB
	B7cVZ1GYyATo7R8lMaNsCHBbXCGL7QIM=
X-Gm-Gg: AZFdTZdcuMGdxlYpLAC8lwtHNf5tql+Jvlf6yYJGmiUWMOJ4FtXWu0l88/h52fLXdQR
	t/g/79lVMDAoOpQs3Ke9mglXcg2KpOjKSy/ABJ0U26VVbiQamkLRSmAxy5lB1EPmnMq5d3EkpAN
	1Wx9AS3fWPFJWPHDx4Jv3X1pByfc1AaIrRz1DvlFmoWG4wqUCG9PkxlpsT7ytAzpfNBZ52kwX/O
	vgoOuNZymiR+Stn/QVw22IRAJNxbup74TvZKC6KwweP2P0AiK716GbnYEb18LwdL07VkbVULmWj
	I4PYAcsbBMLU6qSxE1VjcM/okuRmAJtolu9BpMzBqyinUK/xA0LpqhVf2ncei9LK3mC1v0u6Fr0
	0rGxY8RRCSiA3KqwyfNCquTsHTvWkyPc1n8jRpiiLrUnLg2D0hXdiRuvGTD8=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue
