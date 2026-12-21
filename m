Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878387;
	b=iLGV8ETnnF6i0IWe8zh+C6aVVyUg8nXi4IPoTAgVp3+2PBvIkVmlW+TLvpfbSkcoA0XP
	 TaRDT7X2ZcRW6w0oKedzJAQHnEVHlwKyDgFCnSKyDNFWLp3lXtlgb+YAW37W6ytKBtMw9
	 xj5WQQClSx9cUvuE9Y062brFN+zRCWtr5two0TX0DgI/dv0DOcH+F3OVIuZNoeX0ewezn
	 8PWd+v4EOfmnLo6PIXqpxs2GZ6AFeUDHCpG2XZjz6zMqpR7SFaZz/GdSdF3kHuDi87wbV
	 w74m8OJzRkpgtLyHf3FZhOujNbIVdDiub9s+qB1SrVvbaet3+HR4Dyv8Lv90Sb6wzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=h5EMHj9MvuGByPIhJ/yULi3t6mYL8uITj16SLN62P3RtQroWjZUwhR4x8OF0iD9chzyj
	 0rU7YtLiLK/QgOP9azoZUKpg2w5xTntT3g+h2Mg7BEccRwADzSPMaOsuOv70DIPgsBp9l
	 1w0yVZHQQeFWoExHgWpgHfj3tDU7cLGet3RdEozhKWdtQ+cMQBX6sOSoNBLaqwkW0sHp5
	 pzRZ8lN0fdBP3yDDrooDZRa5LmSEyTTu+clH5XEbex6rfVmACH3yXSQ/TnVgJocPnhS2N
	 g/w11vkMUTx88aNDXKj85LUyTcPbYcH5K2XKNBGwG2xV7WU7DqIAn/J8DoiMuKe+8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=at6XAfF0;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720B960730D6
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720B960730D6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=at6XAfF0
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so233867a91.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878386; x=1798483186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=at6XAfF017bydzgpXn1PuJ5L1jG7ix4NKo4BuDoVfqpAZ0EBXTE/Z7nCpUcQ5Gbldr
         4Xb61ENFpKzMRqKGWlVIpD6K2YoPtauJQUyxXveukJPf6zNF9omQZwsWn8afXS1ZG0Sa
         a6V1UBW28LiDLmSBwJ3OZX2kGXquOutiZssk19bWKyLzpdW25mYUEC1SHVWrip3aAuIo
         vuXAFe2Ik/3rEkh6pOiaW4gH7UTp09TwYZAE3JtN8Lk0Je//MstJs3islXXmin7RMDOb
         Xa3Ktw0vI/VhznShHvl34YwtojX87Cc2lVYHjbNtkEFHgKWEsTtVBJcJsrG05RFnlsFl
         rFgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878386; x=1798483186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=zTur1Z6jMiFH3wY09UWUQm2b3FvCDQF9SOxl/DZYyPIGtS7GklGJRH357b3Hn1YT5/
         n2rW3ecUHuDmfIWPfR61ATYOji3G8ThmOYMo4QA91XnZGhHLyzia7b9gNKqK2ReWOQMk
         2w60etGce8+C6J4tLZi2bbxGij6xb8qaf/lFiZT+Qb/0FyrX7QyvpeZSD9biBmGjO8NF
         W6Ez/ZxZL3JBHFsQYOf5JVATxgPWYYV4BBCypKb4lAKD1iTAW/3tGBdWjk0/wFzGI0+B
         ezJINoUcLyDAkWrVbyufr14kVZBQUI1mO+GmMEgtBIIB4TSzbacTe3rz1hdY7uWVkJt/
         YgMA==
X-Gm-Message-State: AB4q+uEva17qxbG8nWBR/DrMrsOoVVKLlUoQXLzs4CSyH+Gxx9gdEJde
	iwfrzN8XuXrGU9N07pvNoPrLx4oZHi612MuqSRGTk1iip+xJaSIfLa8inBc19JBzYYo=
X-Gm-Gg: AZFdTZdaXgHQM9lxEIobqL7Gcf28716BSj0K/JerAl6u2woIuASdaCdcqhAA35PfLPd
	pmMhNg8dauBlNSkz2rPLZEWj6z8YTR1RK7zhDX538GMkfFwb8T7w6KswjEZf/BqhgGBETJmX4u9
	DhKSCfzVlif8evWqOHPrgNiBPF+rqzw7X+6eKYkfroZ9U2X1BS8zuDuPiANYa3PVmVQyLgeVRAY
	NK+69k4+mABsEHgiUmmyONql5kyq9gCCETrKfPQazTexdgho33PJ5UACRR9EQw0fHeWP3zLbzYt
	GB11vaEdgeRhzzfMWiwgnYWYPrAMPEVfSlHoLM9PQVAi114i4jeK06k6vHuNwc7z5znMWSJkJ9d
	brQq1kokiUIJ/rW51yNcjnsHsFOkOr1b2eMtH6WMbKgcT6FyG+oPd0gcJHLAbvopU6QtDzi6QFZ
	id3xWHowoMcxdc0q4OS8+lVLKNuPHWvJ5HKQJNjqUhxbnDCbQGCcSEkcjIyOZuaF2X8Mj+KTVv0
	fnwTl0L+dpJ6Rf0nbB6DZg+dLYOWE6Uf2xSsMLdK3KgaXHHN6WCunZAHMqJ4aFBbNNZabU4/vw4
	AGLN99RGTtAPhfez2THy7E8Z88HlxwsnTrVVC8gQVJg0OgSXshwN99uA7yIC18kEaK7E5fyaxmQ
	xxJb9OWu2UqBj7rN4xu7Buc/Wi7H4ZcUVx9Rv
X-Received: by 2002:a17:90b:4b0d:b0:3bb:7b85:218c with SMTP id 98e67ed59e1d1-3bbada38c9cmr590797a91.21.1797878385724;
        Mon, 21 Dec 2026 10:39:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:45 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Mon, 21 Dec 2026 11:39:29 -0700
Message-ID: <20261221183927.15351-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

