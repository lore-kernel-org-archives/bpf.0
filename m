Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625803;
	b=2XF9gs54cwELo9WjhqdZoX60YMs3kXRbE15UUsUwb6Zq12JYqAIOJxp3Ns+LoV5aRzJt
	 ylFfn2HtpYQbJgJyaOVOVCr6qDcbxlYCTo7Z6712nb9B8V23Xk8Ftbd2KQso1n/byrr7u
	 NSC5z+chtggG0TvK0gipUeHbGcYKU2hIoZd8XatuG0uM+XiRzGVmnlynmLLwKwlb84nl/
	 oLTHtueNyAUPLTTe+I0ufKf7DXY+dJkHnmW2jtLw+C9yWRAH6bap4qEw4HC1nRir8QDmc
	 hw4zKq6vLL+H/RdVMVTtL7MuUPQZyXXjcalDBtUOdyGw589yF9eVsMTYzA1FHvEbtcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=EzgJtSEjXtwSHvgepF9gPLJbJyS9xDyApjObmY42EJaDAUcOlM++RGVAIDtOWEYLoC7l
	 E5o5iCmLmeAmLWnwVzFbK38j8V0kPV11ixhssvxdZ7FY+X7SyPueS7i/M40RO1gVnxXdF
	 RTknNvkHaoF6k11arH2PiMYO1P8pB0MVL9CafUJKWhAvugwb0C+o+iOi8Q10eXWYDDVZJ
	 ZGawJM8mv5qdeEgOyLPOdZMlXDZPLq/zNR7bs72p0R9iXR/gVQvXT4yR26sFecj8IymoG
	 IhNlKvJ5FxlWcr9KS4uTzOHjn+rA4FBI3SEur5oyeLeGSJ3Ipum3BdXTLHYpSQQaAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XLEFo2ig;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E052606A33E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E052606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XLEFo2ig
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f55f911e36so7471585ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625801; x=1798230601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=XLEFo2igWG1hRIQxaDYcbgt9fFUTos9JIZ2dVlqgsdvvOPsTH79pYxPHKeu3W4Kklc
         Lyp0KhEc0RIj7ayh9jAnzi9C1wPu8RDw04n+7uW5S9xqpLNlzQf/NDe9KEKzfVblm2AC
         wjkJPYx9rGWBlQfA1+c/7qN6tvFG2ZXS6DB/7JAdUzHrJoO2IkNLVFydeiXBb4XYwOum
         Id5rWwxEuXzPI41KSdtv8WFLMCoGk3UIPRXRDHNgf9rbqLtNllqmW8t7kPiMwrx9EDFL
         mglzLFZ8kN70VWCPUJ0BBjmtLDibzVYadONRgi6FaaSo7KN8oyLCG4/K0JxhpGRZgo4H
         4+Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625801; x=1798230601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=wge6t4ZkowbPjBkgnFy+JB+GEJeir5lqOzWuZx6845yA2C9tpEGMCXzduhQLvmGAi5
         ZFwwU3ZvOONXbhUYb9OfIyX8zhJbgg0dbNWfqmLOqWGy8KPi082j4cxVM6Kuts8UI7Sn
         Xmkm11PlNCRDwjJMlpcafQRBD20UG9o+6JvkWFh93emtHlpyDK31j/w6zMIIcFmFSbdf
         EoBy0ZpAJkq+OGp8s0djeTM61nhnB20mMtatUo2YV92zogYIGQ/dhNJ7PcZo1EAAUfNZ
         VS9PV3lk80FPMJ/c1ADw87LNPss2qd4b3KXxtEMOal3gbYrdpxox3MLOf6s7lEiaBIvy
         mXqg==
X-Gm-Message-State: AB4q+uGg7IpTG7aan7coLj96AlanPB+qKIxXiEtts3bJP0sQMWxK8sLu
	7G7buhn6AW72noMoN1ffuOeOad3mvZ2epNasChgtem/7FAQbRYHXOtWIzURYcnLqZVI=
X-Gm-Gg: AZFdTZfbF5Vrmjb6gxO23f33vxpB6dL1lUHfXzJZ8SPHU9RSUytbBszy0b4cTBw17s+
	wv2O5/T7P14dZ5FvcHuKJSZ7Uya1lWVdFeaK0b8ylAjOEOzciQoPMgH0W5CpxRyLg+seqBxAdXR
	hjRF2H8EzYIMPEVCIyLx9uoIJ4oaRfm9f5fTWtgl0Gj35m3QCWUiOO/X2vrRg8jTj5qKkYfTRbg
	oasoOcR2AFhB6cEqjdyCEwWboQwm3DZFheJC++LpOb5mcYojrxL/qt6VSuelN32F2tO/bb8NJSO
	mMnpuL5mk/HemS/X+9rzPhjf3oxeJMWXDIfTazKetzxxTsqY9LPMXBEC63U8vxqt+/hcDlZWEdT
	w1assMQ1hkxzyfFxCEtf6Sd5qGQOAGGGwKDUi80GZjpbNiD0JDITXI8CQ9hywcl7T+s5REy9bUL
	d3qzCJQjd0nb0sh8881/mGE8mCLTdjNHysYoBOmx/mYp82fmmezv5p+mTTH5428gOHYTuKDD2OX
	cHtqVxIJpjPsb4D/N86XiAcdTudirlxVf6c5abV0yVkGuExG+ik0PeTbCTRWbgFYfIYsMovBPTq
	sOChWjDz1iRRCtuC8fQfagH486gI/HOY6+Shw/9BUhzRygVYSTp9dAK/Mkxpew06Ib41vxnwpNm
	46NG68yubZGDK6Q==
X-Received: by 2002:a17:903:354b:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f5808abfefmr6662225ad.22.1797625801513;
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Fri, 18 Dec 2026 13:29:55 -0700
Message-ID: <20261218202953.3275-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b0..ce56fb32bcb9e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

