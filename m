Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465476;
	b=4V+51MIokkgIKHn1OsvZIf7wgzkU38SahXqmx9CVmvz3d+PmqB989jQgTuzK9duci9vt
	 gMN+Uo0SJgvcqtNfisHLiCKGaw+5DvZ3c0whY3HOU7VSof4KWg3fXCFJyEpPTbQPtzVEL
	 dszIqtu/znnpB3ghQXWvUV+8pNaBT3412/Zozyn+irBwhG7e/+xc7ds9QhOvSD2nq0SZo
	 OqrgErRZ994Kv/IVMJXtJ1OhckJ1tQO2lOucLNSQwDWjFKdQ9LonaDD9aklAl0IMTDJ6t
	 DrF3QecrKItO9HhXTYUJi2E6mkpLsc/LKgc8/Zc5suJyy0/Hb4MB+QdqQ/16CtkzsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
	b=GADimvgZNFGCnmnl8cMMC6OyF5SCdB13Z0nwg3y0QzPE23tHQi+pvZUECkwxIvTPF4GL
	 cBhM1bPgBIzF5kzRYpjqkPDpIRvbJOzOmfrNgHB2t7WMCU68g1CHNpWHUFdN/+/zn7pLx
	 e/F5IVf7qXyshIRMcH3UF2HtYquLRzd8edtUUfVnENM7UajRreUSMR1niozj0f1czzUPR
	 VTxkou7WuwvwbXMdFzH8pOKzU0ja9ptdRS1CAvwN0eVPs0uaw0TKKqzRVwrNEf89Oexye
	 iaHHd1778NAsHeNcDvmRXLWe8v5faz1l9Pj09uoVvjothVUeyuziaIF9V8EjDNlP3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+IJu+D;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7633A606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7633A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+IJu+D
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f03f549e15so75342e0c.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465475; x=1798070275; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
        b=R3+IJu+DSpFk4LkfQ2W+tuBBR1DY5eR2fn/WseQekQ2tjOhwiQIfSqMF3lO2RMV5Sx
         4+YIzDO5h8u0a7R6jC3PlSoHdmCH/RflS32EZ7yMqYtvk4UUmgaYOGXo9wqoV7FIERIA
         aSZvn87EFg5FWg63iah/k4NMollt+1jYa2R7SAkkxapqih3oa78rQ9uS1ZzmC93QGe/k
         I27lVrxP5dXsDrAkVppwqwxdinJP4Yf7z/DES9fR835X0O6e9Dgz2VrrE4AjGzubYh2H
         wJ88+On+2WUspCJGF5Xji1oW0pJELieg5GPFFxriPNJUEeUj3F410513mvkOxPVilfJP
         NiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465475; x=1798070275;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
        b=lvz9rR5qZPgAhqvHnmpc7M4pLB2qrsurMWGihh6WP8tbwFr64vIvQrP9mt8zCAt/0X
         FWnZVkcEEE4bSOWhmZ74eY4cgDLR/75Bbp239hN1/uWOZy8RyVxAz7zuTZmkn9+Pj4ei
         gbD50B4kem0QSMzNB2KvRZM92/tA8MSiyFKoRJoVDY4l0lcTtviap3VdzErkqIZmW9/K
         drj8sSWxNkzAXizI0zp8Wd6gODxxKdzu1TpqZT7X1k3omagfbgZGg9Ob26orf4QMOBid
         pGk+y3MNTew2f/CRHjTXm0Lx4yMph6TTTvHLBRSIeMl3S2UwkjrBaCOmHQCMTMxNqRPu
         QpSQ==
X-Forwarded-Encrypted: i=1; AL+hErH/mJHiU44KyWiJjl1mw8hraoRlIQ80jq/2Qq0tXIXl4sXIpixivHFgHyrUgtY0WbqxqiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeVeUYWZSVAuVZndTcNGeYQ5Wh2HCfSvIwKbzPSN0JcMSwB/xn
	z+fapYCWzT8cj5tPdFc/tF593A2vj4pFWwP6oNygjejVGd09gNpP/nn70QrvDg==
X-Gm-Gg: AZFdTZdPol5CfPdBI0xSWGaGBQOQFpJf3Mm+ww3045komwyVYcUrb2fS3iYdM7HU7/j
	Cp3rrp4FIQTLVtYLcZQGGcGBO2gAPtaCajOgUZKJoGgQoxyVQd9anL98ThFm/EaDHPlleWi0YT6
	9dRLCUOBdctP9IdidOKj0V0b0rXz1lisfq8VLWBtbdplhOH04gNkpzCKLQL9hbtqN16tiliO3g8
	DIAGfaVvtdHZSEqz0lbaLSB4UaXGRFgEx3RkwaW36Qz8a1Gc7VivpOpF2HJ10cOxSHjImSwSf3K
	Ej+WxxtuZfiLXCPsYr8wWfJdEeUMNQccl42VaYtinhk/S8M8JYk3JL1tqFVSioKwps/R61xsqon
	dXTfV9TFahYCB1c0F9tZ9472xiDZmgiDU+L6bnuCR6Y7zo6j+FktjBjpShqcE5qHWqYrsu18Xxf
	RuiFmYSEq3+7vUNFowf7fjK0OUKWa7sAmWxrhgh9CSX0P0q0QJxXjc9tqT6OFIDdug40qXxRtUh
	YIXcnfWQzEa3H551D5esykB0dRrxAb5G9+doQuSnfJbW2+Vf9k9m6WEzfPXcn9IZhpDZ1dEXi9n
	cwZcCKN5SK4G3vSLRnsU6cKHEUmNn4a//dfgvdksWrxC+VG0ydl574j87yASLcXcvy+ndSvB//J
	5OHxIlYS0GtjRHEqurVah7P3LEpmfWLVnl8I3GSPU89HHqQ+CniqT3EQ=
X-Received: by 2002:a05:6122:289b:b0:5f1:7d14:ae8 with SMTP id 71dfb90a1353d-5f1bfb5323dmr3213e0c.11.1797465475253;
        Wed, 16 Dec 2026 15:57:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm1864846e0c.17.2026.12.16.15.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:57:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:57:51 -0800
Message-Id: <DNMKBXYV7Q0N.IK5P4QDLQ5DZ@gmail.com>
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Graeme Smecher" <gsmecher@t0.technology>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
In-Reply-To: <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology> <DNMELOSX4XEP.33I9I7NH716BD@gmail.com> <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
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

On Wed, Dec 16, 2026 at 03:43 PM Graeme Smecher <gsmecher@t0.technology> wrote:
> I don't see your replies to patches 3 or 9 - can you resend them? We 
> identified some bugs on ixgbe and ice, so in case these are the same 
> issues as yours, I will post a v2 tomorrow regardless.

Sorry, they didn't reach the list.

Patch 3: ixgbe has the same bug as i40e.
ixgbe_xmit_xdp_ring() sets xdpf only in the first Tx buffer.
ixgbe_clean_xdp_tx_irq() and ixgbe_xsk_clean_tx_ring() count the frags
as xsk_frames and don't unmap them.

Patch 9: the 3712 bytes in your commit log show a bug in ice.
ice_vsi_cfg_rxq() doesn't set rx_buf_len for a ring with xsk_pool,
so the NIC uses the old page pool value. In a 4k chunk:

     0  +--------------------+
        | headroom           |
   256  +--------------------+ <- data
        | packet             |
  3776  +--------------------+
        | skb_shared_info    |
  3968  |                    | <- data + 3712
  4096  +--------------------+

xsk_buff_add_frag() writes skb_shared_info over the packet.
The bug comes from
commit 3a4f419f7509 ("ice: drop page splitting and recycling").

