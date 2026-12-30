Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661325;
	b=tTLn5RZ7xNN4T7huhxKsSr8GgaWJzDyt2UwJfQX0bpRcRAdb27w/q4n2+PrjAvV3wGH4
	 aIc8a9SmzHXy3lQIl9MZz+JMxVrJSt9wXAjO+7JU2RhD1AiWIuy9+qlSv/Hhma5ClmUdN
	 6Z9pdfse4DR9csdLYYg3MeTAUGlzdLjXvoS9mChllF2CaqTBG6H+nrK6AxjR+bHLeKDAC
	 UUk3LffEviXSmZdrVGP+mym0nFuCMwQoTUWHfxv7kVBz0RnglQNZRtJ0TcetP65LbfgW7
	 zz8SZI08ru5wSmkni6Bymyo14OauRVNRLPWVIVuQcwan63EtHJDorRyqho8CMdrCSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
	b=fmQ6oMzDfgH3aJkTJ+bKPPm1LsUKEIPgIJHeQAH2mIeWihGVp0gB8qbyO7yedul/pT7M
	 J1hBKQqhxfoDwR9quU/5bC9OoLzVgbBdfA1mbau09Z8rxqMoQXbW9hnpFsdN4+G+l4I6P
	 SN5MFcdevC4EhmBPFvsYbNOUTi4cJspE4NOaKQnE/TAXrY1JBKXPZ6suZqXXXivCW05Bl
	 Z2bgfTopjq4LKoHPrrBdcDT/9UOxLgHmOQ8gBk01ztRHY/L3K0AWnmCzFCw6jehtKBu4E
	 x7ep0O5aBG7bja9rB6zkqYFnJxiy/xuyOkXtBFelT1m9AGkSuxe+S9Do84/cNZ3tfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B159606A684
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 20:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B159606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5607935b21cso98209191cf.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 12:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661324; x=1799266124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=Xp89t5tvosvWZQg2yw1297Ly5rl1d4hbY+d+RJeqRbVvtFq8Me10hCwHvKJw8g7uoE
         IHW8AnssOy8+W3TxtbT+aVpAml1L480lJJi+Q4la8rV5OBJpdbxNV8OR8ZVHEVQvKzIw
         BF2Kx1EwdXONLItItn3m6mvK+Mv3GDMBAMhdCC+SKeV1WieNJPQE7hIJJ5fLUB49jB+f
         j0NEpPO6LCOk30DL4Xu2k3ebQwrzGOp318GhlZVaOjjVOGITVtM3GIciP+GaDRMWcUm6
         20Xk0iZscwz94A9kW15wJ2pPo/8Ce3MKe8hdMzPrgFJNzlWeiLAYfLCFZTmfHt7Su4lk
         rFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661324; x=1799266124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=FPefJ3ICbdUg80XDwWqKe0mQCIeCnrbP+xR95Lzc8jZbxwZCTA8EojSczNIJmMyt1f
         fabEad0rDUbKxRYquxh0wTCRQhitz6OO+BDRosajVZ/a8PUpjFK/4HF3UiS1Dyw4wQ4C
         JqPZ6ZR+SGmyYySWG+k/IftdGKgBTOcfA2LUBvJuMT3igdkNilGBab7z4M9sNoP2Ij5x
         GCsoge4jxobmIt1RD2IswLFIWMyWWPuf4mRw18/rkei5iqDkKK6DfVCWgWSovWqOGSaW
         5p3DjJLnzT8+VZ8zrzWjfaJWQot1JGRPlw89A3HUv+vr81KDCU0ULnDyt1+HT4I4apX2
         JZMQ==
X-Forwarded-Encrypted: i=1; AL+hErHAzN4h7Jy+i4crPmabR9SQ8ywoEHyLjMNLg02VoF/d9t+6mt8P8Hhj3fPfjr1lzwxqs0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYd/K9owqo6eupMFHHsh/ldmdU3QDMPAeXcXAiTrx8vRXSLR4y
	TzUAc41uDXFUTSTFQzxpVvu4o8FwjZMmxvaDPkVdeIGlNIM0tHqDytjn
X-Gm-Gg: AZFdTZd63Yn69WlPSwS6Ry3F0VagO7FCIK5qiuuHaMnjYtKFtz0DY05tRkF22Puir/I
	J7AKk90ClrwWWJWedJ0sh1/lw7D2+Gdixu91OTM8Yq4A6JcejRNYQh/xjAKVdSx1JToud69R09h
	qCnc3O8pwbr4sxMk8yVrUOFLynrnZdheGUmDT7WzBttcLIeSUjhIJBiIPbZ1qDkPHgTn2G8sfVD
	ceoyHNpcecTtcnGgI3EAbzOsLyS7zdaMuBuQzMLcKkyKxaP18KPZ9XolzHw11BprFuTQ06SIA6b
	Rl3jkWWmQ6i0JInI3e7c4SXd+UtJTghEWqESm8zRD+ab+DS9gOfmgfQ0YIdSqnyaxjd/eGYRFH6
	mzzfawKmg8K/PIY/gZ7SXYq27UqwdW7v/AbN1JkjeHJgIqCnPK688SDM7wVwibOuuiSJaU/xVMR
	WxPgxF+n8iIEG77/vUHAIueY+lS17VcTx5IBk/QCAco3NVLtpAg4nOI/LlPDGVksy3V7L+eHaaU
	mWZBDeNw5pyP2g/eMrMk2Xk89G988TBS7cHp3FrR4GxDHgb4VGz+LzHTDsZlWwSLEQj6W72Cfjn
	K3tyFKf7KJ9IJQigssFZD0DZ2PfUHhoAIT3WIptr16zKQQ==
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id af79cd13be357-9562ba34380mr5250839285a.69.1798661324195;
        Wed, 30 Dec 2026 12:08:44 -0800 (PST)
Received: from Turin ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1627154385a.43.2026.12.30.12.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:08:43 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
To: Tjerk Kusters <tkusters@aweta.nl>
Cc: Nicholas Dudar <main.kalliope@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sven Auhagen <sven.auhagen@voleatech.de>,
	Richard Cochran <richardcochran@gmail.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Paul Moses <p@1g4.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v7 1/3] igb: do not let XDP frames span more than one Rx buffer
Date: Wed, 30 Dec 2026 15:08:36 -0500
Message-ID: <20261230200836.3699505-1-main.kalliope@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
References: <20261120-igb-rx-ts-fix-v7-0-63b03045978e@aweta.nl> <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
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

On Fri, 20 Nov 2026 12:10:38 +0100, Tjerk Kusters wrote:
> Such frames span several descriptors. When the program does not return
> XDP_PASS for the first buffer, no skb is built, and igb_clean_rx_irq()
> handles the next buffer of the same frame as the start of a new frame:
> it runs the program on it and may pass it to the stack as a bogus frame
> made from the middle of the original payload.
>
> Limit the receive length to the configured maximum frame size while XDP
> is attached: in RLPML when no VFs are allocated, and in the PF pool's
> VMOLR otherwise, as RLPML then has to stay large for the VFs. Larger
> frames are dropped by the MAC.

I tested this patch on an I210 (8086:1533), as applied in dev-queue
(b4b8b9941870, same patch-id as v7 1/3), against its parent
(96dcdfac88b5), three runs each.

The port was passed to a KVM guest with vfio-pci and cabled to a second
I210 port, which sent the frames. In the guest: MTU 1600, no VFs, 4 KiB
pages, 3072-byte Rx buffers, Rx timestamping not enabled, and a native
XDP program without frags support that returns XDP_DROP for the first
buffer of a 4096-byte frame.

Without the patch, RLPML reads 9728 with XDP attached and the rest of
the frame is delivered as a separate frame, in all three runs. With the
patch, RLPML reads 1626 with XDP attached, the MAC drops the frame and
counts it in rx_long_length_errors, and nothing is delivered, in all
three runs. 1000-byte frames sent before and after the large one are
handled the same on both kernels.

The VMOLR path, rx-all, legacy-rx and the room for the timestamp header
were not exercised, and I did not test patches 2 and 3.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # I210
