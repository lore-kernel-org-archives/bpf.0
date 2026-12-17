Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533029;
	b=nBzhkppPzhmy/MjZNudgcjDBA9JMAzR7RfRE6yVDcb9wXbJIm4shDdnsojPdPuBPp4ZT
	 zN1H6jr31Mxkf7tVleEp+xglDz4/33wIePc+u6iAQ5aeiLTshjnfhEGkbWx7fSkO6SJfF
	 HFjSUTqB1LGOIXMeKmC1Wde6abN9fvN/z62/daUvFFuioFXf+llufPlakoG+hAUvWQywX
	 arlnlw5S1dDPgRWS1bt9GHLuosbSqktNQ/xsP6UY/qIn+CdZ7CwyUt4ncx+ZN+J6mRiia
	 BbRRdSXKaq93eqC4VS1Egrh/v8j4SnXd7MNN/MmQR5gMPnuxSwrmDUY0LxplMkL6nMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
	b=DVUuLPNcig43crBCSTytexXYmbHS4uAY+YZ9dwIznEe40lWlPSDY9kzfQTGoGIcp6yN8
	 aATXWKuYy8gxZxeYk4q0y+NF862Ho86FYCniQJLPXCakij1KRF4pAfANoO6XfAoBsVV13
	 0TUyVTHZxwYi/O9fV7aiyuzynoItJQ/1koGXwlofwIjKIqT+U4rdTekrz+9Xpf++93XQT
	 dyhK3wjxUyP7FeoW0+pSwjL8zBC4ci+Eop2ZFLBi0EffB8hu7Ixg8EzGLko63vcm3Jx+7
	 D2A+eRw1j3dnZfCQhoUazdCAK/1AEyHVqyYUyKSv8sk78LWYbW5/LAn5IlQDZbXXexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=axCOVvQX;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F288C60A2608
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F288C60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=axCOVvQX
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so633169a91.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533028; x=1798137828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=axCOVvQXvw6HOexJ+oZQO/WdER6OHrqb7bEXG2Hk0izp/CVJQ81rhUdHKXjuX7mvsD
         bK36taBEdyz/RNTh7v/hxDlNHwHmD4/BuO33D4Hes1p/CyqKHer/UOkpt41cF6hWNP3g
         OZIOBuleO1gkeLXnmyojN6rnVrWyt/sSjRuDqXTSLBYzDaYvV2pEM1UzJplZnVUP62uU
         DdCfAKZIgT2zih6KtCMgwIkqsfGYXYUnQcWDEjY9JfSY+uL6KzRpR7PYwqVCEhCrOgJA
         r2g/guYnF4we5GP0BdAo8Z4v36YEvqr/u0ogoeCrwqSTsuiZXT4Mads9gaeFNikt47Mt
         jfbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533028; x=1798137828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=vLtQKZsgqbXm0YliNCNLjuZzlYwNk0ff92EDu/5uR1ngJGU3HHFWtHebpOM/xtQb7y
         aEqikHZlM2BXygV9RQhIHddJo26eEAebbIbkTlWghyCidH1Gv0GyoNHZtx1BjB/8wftW
         pIp6nNSb729Dq9yT9Eh/IEwPvkgxWtg8Vmb3QScAEA5/oLFFUASA6XMrCdX7YmYrqIka
         dujDzR9n8dJAf66FPoT77CPvys/02s2ol3mXfQIdwS01SYwVcuJ1eQiMVCwftVYDAU1f
         xZnN7bQ14QBT7/eXKWS1P5eHyM3ePX8F8XR9MzigJPdHYuiXNN7mJOCKDoltXEglSC3R
         ukTQ==
X-Gm-Message-State: AB4q+uGOb/its/jXz9oLzLEBuKR3FpCusFdSQYl5YMsVG3b/m/SB20iV
	lqnb6+RQ1YkveE+7CNLVoMD6tYJran70MK534TVV6mdKuXRf55uzWnXRYBm1olNAj0w=
X-Gm-Gg: AZFdTZd0Gz44zko+StXjHPBFsf1K2qvjg4YojbeoIOB1bfcxlMQN3QHYN0r0JsG0Y28
	1Uj20qFkTpyN+fffSTDPpBjXiq69ckc8M5BGMZ9vYE+P+NGJYWbMaqmzWAfWOZ0ReBGwjoDNPCr
	4Tc7R31f3cPNDOxvAHlAuDkIdtD7DHenAjSR1BRxJeu7OPEUpISB6LHoQkpARkwYNUSVt9jz5zB
	p7WglEgYqPeQOUXZfNrxQUqpLr2dCSKSukxU4Nubn2fK3sMhLyyXhuduqMf6+3+POnCn5n/55jA
	ndSXGyMUsYx0noQsFmJap4JXGAblTHyKhvDQolAnvTtwBDFBxHmL/g9RK3B9+jDcnnSIB7oRZA3
	iJRkGtZQmJsMED7XOKJh/b3nxaPztk+fdd1y57oYdCr6WM/B8pQTCyhmUhjT6uUL6WJAo57p8Yu
	0sVtJO8KntwFVlKtfCGQDhyhyRhclHHBP2H13tJMnhXBtzQpbGUm5YcHGQUQb0pJRMohzCxOznI
	0abYDrCoLyF6T6XAlEE10K4nkMWNiG3KB3cbCGO93c1kxOqN37NP3M9elPQ6d+pyy6sJYjBs91C
	b+I7B/gAhp5kon+lGi7XPb3xfD7a07r1p4l9qPVVBsT47pXwI2znZabUk2XxCuTP3O9hTrAmp/4
	7WFFqpx50hG0=
X-Received: by 2002:a17:90b:590f:b0:3b9:5ccb:6b50 with SMTP id 98e67ed59e1d1-3b9702a1dc6mr2102213a91.58.1797533028395;
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:24 -0700
Message-ID: <20261217184316.28888-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..d25e6d7cd1ee 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

