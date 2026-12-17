Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533023;
	b=08hc1uRUAeLCZcdUfX1l42X+CtKVhJiUhgQQtyuVGOl54UWEU7Ul+ALWSODOKm/oP8vE
	 gECwEslzSz4LraMKhC2Zx48mOvet8jMEwC9SV+GRCU+ueKV3mk4mxX/lwL1962d8IX2X6
	 xhsqag3r8B8keg6pq/2/PKWP/NISWhxDLs18HndR5CUohxegUlWQsx8zPS8nZcv/RUOEE
	 hqLKGCPLnI6IXK49znInuoD9IZjLvn+8jTZ4qXJvSCYmv1LiNnKeF1YC9kbjqXbrkS5Jp
	 izF1FIHwSlCYShEO1oNmKl8+cGeJJ/zuNBChZY3P3LolsPKJJd5/tJfluHm6vlzAp5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
	b=RDKhDjQ4fK0QjuIQiPqayJifBer68g3DBOjnkimWacHdNeDza2A9Rfb2AimLeRBut76m
	 xTtAZtVaurfsdIMICARfCEBKs3MtBs2uHTG69BnDU1U32hYR7AKfKMOjP1rrNSTiLoL0I
	 gqwD5Ek3s4bjszzuugFg3iTLFM5kG7bkwsxeRTostroHDYmZE3CW1RR5yihTKhrsx6TYt
	 +Qltf5r1D4AQuZCQIWAb3e6Jwb0/DRS0wLWTTYIrxECrqS90bwnLAJj5Fvcajt4VVsLAv
	 Z3apLkHwI/yn0q1PHD8p6xNOuTLeGubNaF6lu1QHYHKt2mi3i0+XfzRo9Ti+UHxUDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dwBSMglx;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F4606A68C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5F4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dwBSMglx
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so497547a12.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533022; x=1798137822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=dwBSMglxJVOBXkw9h69I61e+54JpFO287YfZO+AC/EyPFrAt2UrGqB6FCVuHZ3kJRr
         eyPjzyENjtMv4JA5hjZAZ38MBi/jj8Qu1tcKj6P/KbH8pX/GO4i2mAa3GMB5mfc9vWD3
         fYEZi1OaC2sul/PC4P/9UCCIt4sJG/jmNmpEsBPFpLyMowq9iHFBQQHUv5UIDfe/83AR
         lvS/UBdVF0pfJHzvfidsowYc8MeIMC/J2CYGLSLLiZDviwJNPjWDSk+Qviq5spyI5ggb
         M4RXniH2UhyX8XKLzTxyzj4L0W3/sntBVCS0fAaMy6i5+UqGfz/bdzbPjO+N0HgmC6zQ
         nxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533022; x=1798137822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=Rp5EjFHIeKlSVzewZW2kDut+zMLVHT2VZO+PS7gUnCgsbwSkvmlm8Hy1zC2vLuQql1
         6xBkxuToeEv2u2vyGLc2N5oGAspMKvrDg+MPhQa7bpMFdEf8wVI1/mTWRWSRbguwnkcn
         DI/j/CRiZIGQhBB2cCn7zZ0oODi6bUnUzcBhJPuhP48mbnzxqbRA985d8caB+QDDJ07F
         D7vh944sbd9Jg1RzfmmjXENtRzHxJKwDwqrUVfOlSV+CrKcZ8du146OE4X1+fJV5MlXE
         tMOsKzruE2Gck7Emi1E4FeRKdVYSk4Z6pvzyumDcrh9JzU9A1h2gYTOp5bdTlYb24xlE
         9y3A==
X-Gm-Message-State: AB4q+uEcw8sV0H9TlcSOy7/KUxWg3cw/SvPT6vnKrXV2bvr4keGJLYsj
	zoicDF8KorkeKyOZCyOrH/PNXR1miGH1aemJK6pHIKVyDbC7oPfw7TFX6TS9LQaSHdY=
X-Gm-Gg: AZFdTZeYPtOXBW6SKE5vnJ+SIRjoOzJyP5W3kR6gPHbVY75sDrGh/NRndMXHJK5sGkP
	qonMR/CLhN9t52FVp8Qwdab36vV3yX4WktdLBpb8AB0Sb491mQBozWEk4V2GQi96t3sba/TKPh3
	LfWdmIC/l2pqFXBUD1s8xj3xtEKtlk/DluoDmwtyPWAUQCfIShyqATmRzF+e0pd5Jvt4JGgary4
	HeFXbdFBw37VcpXwz0nc+c8w+9JpOGSAJ4CcezUkTdO4g6jNrdZK0SGo+S0LWL05GKmtrTXQFRx
	NsxGcQL4XwkRQW4nK8gNHBRF/SRifhnXdwhnwU4i6I2K4A9Vf7/MkI3wWbVBPOX7VCS9HO0TnEz
	YZ3XQWf5urWo/Yge4js4VoiR/PYiuXNhay6CFQshRcWNNUiuAVFQenlCm8Bii/G/t9iq5t60VTL
	Ldq0EJ4L2b5+iAw7XJh34UYZsKJACeFB/ly6v57wqWHpoX0LuIHcZDUzCgvys9+dbvs2fZZxZxU
	rRSdloOxSz9iPCyXWhtsi1u91v8pO9l8BZ8+klhcRnU3hIvIjcyiClPbxn1YGZQr2Xww11lWONK
	n70HLqFw1xVxz3AfRI9EvQqpMjCKlpH0I6G/F28ALFiOmySteYpz3sjOIF5mexS48IX09r1eKS4
	nh37wDEIahO5j
X-Received: by 2002:a17:90b:1fd0:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b97465778fmr1694685a91.17.1797533022107;
        Thu, 17 Dec 2026 10:43:42 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:41 -0800 (PST)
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
Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:19 -0700
Message-ID: <20261217184316.28888-13-gsmecher@t0.technology>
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9..2a51fd482033 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3

