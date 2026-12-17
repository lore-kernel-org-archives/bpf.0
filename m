Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533025;
	b=eYVP5rfQbrME7Z0fNIat0A5jU4UK+AparNvcKVwsefSsKGG6gPWfdYRvzEybmV5CPfIy
	 PenFiiE9ot30QvpOmA4oa5nvNoHCaEMS7s0fR3+O5JXBTLuI4ieXM7WGUHE1bxmjtgfIN
	 vinhACMLC5pSkzNDdK2519lo0povCzey6DZyQfIJQzKaTPhdA7TO5HxdzE3KHTxOOSXjC
	 HtEmrIyOJ2WTPf9QKEBemUJcluyj/2Qgw8PgSQzq6HgbBt+ZrLcy5rE09pYIpy2dl/G17
	 sO2lWDMLyF1IWP7w4ltOPpzbUzXAlWJPomLEa+XZL16VNhY7sGjhLntxutWAEn3ZoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
	b=gD1xmFVVw8aYAc6hde5ZJbKbTUcc+ZPZA+ds7ONzMZB11Oa0APp+W7ayD/zTlVmQy6JV
	 qlgD+eSFtydCaELUi1hE1grlQS+BS21+wUsKQrMhTKZBv0fRBTSXNSaed5fhZSP6nALc/
	 jG8RyuQW05tpl26u/RccuOvZt+CvQTx04hFjenN6K5zYvBtlRuico0127C8MXa26TmlHV
	 zbV2PAawaIrqbXCTYIxFYGs7MufYpIXvV0YvStpELPZFx52flYAZcJFKr6brwBrOSa51J
	 SgczmTMUYf9v1d1ugBvtqqK/Y9WZ+AZsR63ooHzWmvg8rnM5x+JGT20bRy9Zjk3I8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=P5JMYW9v;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E034606A338
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E034606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=P5JMYW9v
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1010636a12.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533025; x=1798137825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=P5JMYW9vXGTv7bIWHX8oPSesFxeagXszxt6hP4rLrlmtIQZIHNMZITJI8MThCzJhgj
         GzVYSt6ge0GdDIdixkDaxrT6XCx6kA7Jpq/SIOv90eCRZ/58AhkrNMZym3qQF80pz+vh
         hbcXBbgn7Hg50QRLin/LeLeetQA49FZ2H20zjLlUPBsgOtl1ZviVN65WespSsEsCRqsi
         XZS2dKqokzZPk++XGD6IxSLaE3QQKkRBnaPTXy5sx/TM77hUfP4+b1ZALKKw6T/f+9NR
         5R+ZdYyd0tOHJ5e8q6Z7PAVy31yYG5TYA3FCQ1JRy5FB+LoKMRrGMS+kuFDgS8uC7sIT
         oSCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533025; x=1798137825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=I/xToc9iYXyiamGhTsHpKUY25uN94aTVAcO3bZaTnIrl2fqRiSB2bFV3+3c0macdWJ
         p3L9qFrBaUs6GvrxVSLQ39EYXZeXh+z5p/s7V1WGrcLsac27AuNTJ0hd6WcWquFBeA48
         RYtcs9M/vKeIbA2ecXQ163JXQfo1tSmvBFT5C4myC1zbekE4f8k3Lyy04AoFUFgapMFf
         f+JhR8wChhVaccBlK3wPVeuaKY/wK4oGcVe044ek+XbN6zkG6feFOifTP6fsOzcn7SCy
         6a+vvAFL06bhjHn0lxn+j72oYp2+XFjRzUIaVvz0sU+b18JSHZAtN6PgriSnjHDQwENx
         +pyw==
X-Gm-Message-State: AB4q+uExEmfjxfpkOg5oXZkIM+aUDds1dr5STPGvB6ydNzRekrbqLcg5
	8pg0xuwcymjtWX0QGU1pFcYM8mHphcs5eF87Fy8zJmAuq+HcBjBRrMnN3jT/B12TBkg=
X-Gm-Gg: AZFdTZeOwpVKwn+VdosoigX+Ni80EQ1YMM4A0cBrEe10f7/IfuSgqnh6a/XkOeHSg72
	Fn1+/5vHAMVBynEBCxoztnLdqjLjdH/99SqInf4djcbt5FVtDsgjNjuzK/t8zOjQ93dUENGhnNB
	wCswdOhFPu3bReSz+IrKbEd3xEgL2eeRHzDKmzih3Jw2ILl1DM9Y1p3mGqA21i47xyK76mygGlA
	cBc55kcIUrjCTu5ZYmg++NOoyvKuf56DAa9rhKd0i+jw7JIQagMf/9v8MWEwM5JbrxS7AtClJyZ
	ilhm4m+ug+AuVHreg1XaOX/rcVHXUAQPlqffe8iitDQpXGpfKXB54hzDMLVh8nTl1POiKfvu9tA
	uEA+spl8f/xkd+fM5O81McqaU2ucGnWj8NbED3BldL2MUBv0wGE9uOBRTAkkJxbVXsMrBEqFI8x
	zoYeJC+43w9IB6Z19VQk/8u8q6+CZvmhEp7ZDFb/Iak2ZTSoFS9affpEqbtUBC+Jqod3uRvCF5U
	Oi/wlaBO4NRmk38THgJrRVKh1frGWBEgNV6sVOQrjROXzDVcKS7SqOMl//XRNL4r//lj1KynULu
	T4FKQLu25bIwlkjUrh7Q+JPk64qGQ3vTlV9MOLnmcemYh1ES8NfsY0U7Ne38ObeQ+rH0Y2TTbg9
	kPxa8EY422M0=
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id 98e67ed59e1d1-3b96ff96affmr1863554a91.30.1797533024504;
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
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
Subject: [PATCH net v2 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:21 -0700
Message-ID: <20261217184316.28888-15-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1..37ca74862331 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

