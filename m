Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625810;
	b=xv5cbYsRBcQi4flzqSp+KlXxR4kDPfobipVaFBjgdb5wejYXQILoreummUi4z0gO32tf
	 onMUZRWZR0iWNf4xyqycleI0HF6tEZ2TOKtixYgzvkDX0lpPdkA4Zd1H8liwqz2qerNEf
	 weZEyF+9+hc+7jSQAYb3zdcKWAtyS3WCYiHohrE/ZQgW74PcdmOJwo0U7YOis9i4J1V1h
	 MoLPmt3QmjkPY3nFkNo5OdbtjODnNeWjnT7SYrUAUUmdJ03orQUGYVgL0q7QwMUz8OqI+
	 UglhmHrvNl4gfsJJd4MC+gWpKuBJpBG0n9iWdwfMBiQsgCW2uu5c6AeHAOPaZylkIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=l6kgSOquPzH2lt0PPrrQvYaLRFLLVtzUUwHTNPLkdl7A0Tvyqr4OQEFE4iLVa57AN6f0
	 oKdudsT9OIMUs36+zIrz5uIpQS/zxt2F8ZXh0uVF0Vqor7qtTJBdKRRNEEZhaJBpJw1vW
	 s3Q1by9e9qEmlVSE4lLnq4DP5RcFN0YwzWNoEE/pgMQ19r4CIR7yYWCZTzPjkyjwhTLqm
	 yCUjZWY5aPwcXQdk+oLp4SrwCwnHXnyDJE10V1GsVGMzoEDLDKJSgbN0X7HYQc8veJFA1
	 h4CFIlX3PAA2vQfQbW0IGr7qdDVpW7WPmKi7VFL42R+cEz4P2eP2q8uWYiUh5wI+UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="LD/YNpiy";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9178606A68E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9178606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=LD/YNpiy
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f52b18e6d0so11858115ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625809; x=1798230609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=LD/YNpiy+gbxsp0n9qrCKjEMlZTxK6cERXGnPOMYfmvVR4CAZICO2rtvBkOu6J1kGZ
         am8JO39UNV5ccpVAGF2iJiPjTyjGhwhcC6w/SUYNG5o1dxqDscNHXqGf2Bs/URjDK8uH
         FxEQrSwtfwL2xhym3Gx93YyLy+UGrNYeMO6isnX9kr7m1AQo/22lp8Zwf0GVic8pb4Ko
         TuCPsXvyFtwPNbFNwbdQs45UF5vcQMEtxzjp65heBpxd9W2ttylfYo3xpZPNp0iiqat2
         LVQkaCIL2rWXKA1PIRfAmNEbX/TxqKFgvVkizIRfWyYs2zjBTMr/+ZbpeXoOvDbSwD00
         NASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625809; x=1798230609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=13Odxi/X0Yeuu3EPqGcZ52pebDJUhlImWubk/Jk6IKgmgkEspnpQGcw4JI8hpWiFYx
         Ce6gX4w0NA9pKymAX+DIQx+OCzXiLkgoZEZO6WWP6Pkk1G28NaO98ye4X2iEIv23rhP2
         LanFCEEl2nlcaWeORu16ZiE7rntP/cYlTImMUTAxyvsqHSri4y8gVTDdxQfpQ/pydpgK
         q0wJKScaAmwDVuH/mBG4iVfxDNDKXp18bHMK/2KnNUxIsHbElwJLQ2Zfz6AxDj9jXrYU
         x8GS98V3eY/x/2EgRY5EwxDIgbWK2jDxSNQsttFOMjBLzCx1dfRDjr79oMtuXOnrD7Wx
         yr8A==
X-Gm-Message-State: AB4q+uEk1mfLG1r2EMDH/3cvb0weA4RoaQktgZz5M+YKAvie5wEcz7iG
	ahZgRFkeuzCjoCx80MeTwMDOMOpxvgtzTVpov9sGz9Zu2MNjokt+PPxKDo2W5mogoGY=
X-Gm-Gg: AZFdTZdvbZ5XNv1kaoaoGdSN19ugV+olsFGqBFn+9P4R9XTfxRZ43qCJA9LEKeB+Ljb
	F0R68/HezOlymcIGsQ1bl3P21bqanSWRTKb/micBHgL/PRa9r6NX7gXsZ8KxtRYFQOZR84CI9OV
	eVZBPUEclB2Dma43u9hx8TIksx6/SmrA+OK4U7xFS4IObTmHJeb8vK14qjoUoZwaGuyUnAXfv12
	VSCagyhvm+glI3CQFIXlsKmmQV3qzzu9KdeWR8L0NUlCisNA8B7ebe1NeOcXkGI+O0GjK8sRLrm
	swCOCOaVI6lgoicD6KYOirpQAQsXuS4yxfMH6nx/qibZSmwHdUOaynxregzp7Qw1gZ6B4nuQy1K
	gyCJLy7eVoQ4AQ7NB3VK6AhgUzuapggpHZL6z28nbGOPWShpisHvxdOf9W2nzActB5AnjgigaY0
	SmVehy2HATQbJcJ/canST5Waj743durya+BTBc55IRHCn1sDgGfaRgoRxOmyBsMbwXIh0jTNGPH
	Ddq1xSu39XTEQYc/p9dY5Jm9BYCl5XTq2AIGzQIu66/ZaIjgoqoQxcN01NWcyUDmWRKmRNJax8s
	AQaDuTq3lgRo+8dep1eivL5cRq1wV+sXfo3cEEwwlwanXCyeDEvhe4OMm/aCGvwUTVQ2ZNUPZfv
	AgM7zBRMfZSroEg==
X-Received: by 2002:a17:903:1a83:b0:2f4:992b:dbcf with SMTP id d9443c01a7336-2f5492754c8mr57402905ad.52.1797625808991;
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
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
Subject: [PATCH net v3 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:01 -0700
Message-ID: <20261218202953.3275-18-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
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

