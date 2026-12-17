Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533028;
	b=k4Cuw0oZedzntY0QIxn2AJoNtT9uH2s7/ExHLpBFpF6vnRiaBPdSdaTAHKuc0EJoakRe
	 wNhSGUdSlcQH0EBGjHQZsGOOT4Hk8KbFH95NXY1h37NrMotc0rH85iXfJWAOkkW7tvEg+
	 YXMQuc1hHW+0k3kQNK5qaHY/Hx13kPNIi2k/G1yiGfo4aPa28FHwrQ/AQQVUrBjCFx5Rp
	 5gF5cuiIdkPsE2iUje4w356tmjziROfwAp90ir/x/ampDSvqjhQII4DeGLd6Cwo2me6t0
	 P7kJFHv82bX29TNT6MCJ/f7y0s9/PfcYfPREXNHb+ASlaLKk1kcWNbnuaxIfsl0pDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
	b=E510/zei8u2HccbBhkxhFzvu1cj2CRHTcAqknh7pLTiumr7ngACwyOoX9lfz6X30GOxY
	 2ww1I8mGUP0GFXZrANbcys8bs54Cspnk0W8NPG2VrjKliscUQoEKysXrCfEAzl6CQ8ieF
	 4WHL2xYchq/CpSc3UkZB5C02uuJcuwpaNWukVoBCpU5tYHxBCjBBaYXytJ9DZYGR3AZgJ
	 I+GO8qXO2aG4NnN7d7kfem1k3QkZqLgYr4F3WgAst/uxfZ1pxCmPing0pZJLGM+pEUjyh
	 I3sY8t2mAzzajJ3DlONQrRkD8PJt3CKnv1C/fUfXr1Uu91gNI9opEAx1DqqCmNUJjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=etUy6UOw;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB2060A2600
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB2060A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=etUy6UOw
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso504223a91.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533027; x=1798137827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=etUy6UOw03k59f78kpzU/2RqTE3Lhyi8E6de90YOT+9vFyFY2rx7NhQNhJ1M8UoTHI
         zwryLiR3clepQfZQwEeN1reDwbgJj8qR9LzHbvbyLnTTCOCc45LY2/n8kPQQv7qONlfe
         bgDoSk9m3NHq8qr9pai976qoiNxFU1jr/IXUU7WdhwbIlNe1swlSuaPTE5QDkFBe9yCj
         mrPRZTxyCJ5xihlwky12oQUOxuyq6fYS8Iw5zH9gSsgC0oSo+UOeumm55+KsnNmjp8p8
         uuLFElWRoS8MKPcjOUTP+onV4ieoPzOYjYw64Hlk0jkEQ6UuITQIFr0bNm7KQ971hbHp
         fODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533027; x=1798137827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=Y+hXGI3gRzV8UOF29a+gTwmgov2S5h/AzhVZVkTM8KC/Bov25THQWwTx12Jp4GU99f
         X8roDHfLQ0qcv4BRE+YTLgpEu6cTPUAXYQeeD/QDPR4kvzwfSATJm00tC3SyWh4VrJ3E
         8yL1tv0zgOYchzw5Hk1DIluFdVyC8gCC+PJXgwiaHtLU3QTxlXl/ybqxhrdCMpQBLEUg
         ig1YaQiTdR9Ui8ytOOBI39OUbmc0kjvwYG3VHZs62nNmvVx+4tLmmvnwQQqiAey88EH6
         r7ilL1bJQDq034pvofgXkikE7O7SNpw6HKQJB+V+r4tNjv81K1woD00NbMp6c1JFvEV9
         jOrw==
X-Gm-Message-State: AB4q+uGdXSgllgrYdn/HRHQfMnF346Ph1peQIBEzG1eCIKZL1kWTUKC9
	KS3fpjaGKA7msup0I+T3fmbhOX1NDn7hgCHcl3ys9LA3UXyYDUsua+ZWpkLB48dSMeg=
X-Gm-Gg: AZFdTZfom8/LgtJbLHUqRu/F/zwCuivgRiYPVhB6uleuB8Cx/imvMhyyMfV3Uk0wzqO
	u+k+cgOIy2mIYdsVVn3LeNktEh1N/IgOk7k9qYEGeUrknSqRDYKbtpxPzpbcO+GGunMVglLdQy6
	8BukmkHaf9N47siq4LezTktAeSKfC9qjtNru4ZZM94i3Dwc7QDCP8tszKqk02M5QXoN34bL07ry
	MlI/Bw0jPShrNrwPUXccJ/nnYjbnJDCXfE+hHbF2+Pbb1V9PdwlDrjP31q5sAa215Sl1TiA6FzZ
	oPz77LH46XRqXsvAgT4GW4hRx26oCWJHr5Pe3eWF3ryw+ZeRxvJPLgDwzTJu6cev89avgN2e1Xk
	EqF2Q9pIiWeYjPzbVgucsXXUx4BVJ7YuXvEQOKr4hiyMQ/PNJTy69FCGEIyPB6YAG4AipRYpWPA
	DHL2n1/ENBvVDP4kxR0bQndW76i9GE+wHiMniVY8lhYEAytkl1jvjyiSxX5RIS2L1TqKrjkfLID
	wr1rZmVXeh/Cnb9B0cTRNUMYAYsZyA6Etz/GGkOZlYUgXUY6CY9Gw0aKKkHZh8AGICKbEgY8PTI
	9Hngum7JeQdDbgh/LPcEMluX8ZbWzqy0lCtU/3YBJf/w+XpUBelcXh7KADbB4tF+SziRJIKN9vz
	IynnNzoSoPm8=
X-Received: by 2002:a17:90b:2552:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b97025f495mr2102060a91.35.1797533027247;
        Thu, 17 Dec 2026 10:43:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:46 -0800 (PST)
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
Subject: [PATCH net v2 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:23 -0700
Message-ID: <20261217184316.28888-17-gsmecher@t0.technology>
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
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..d40aa660325e 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

