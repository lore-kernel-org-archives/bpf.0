Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878391;
	b=vlJ44cTkAuyc9A6GA0joOlISzULM4gJVC9GtYSztfZpktoGYMI/wKMjSRU35JhAcEY1+
	 OAI1TXqUzywuxX2wQ66kOcz9UbdnpmkE3JFzakvySSlPm6PN3xFJh32r89vYG3NnzCyjj
	 chM1d95yy44QIwZG0dDW+TNmU14h7tMaF4N24DUvRdzDws7M3bZShQ8uZuYcLn+yc6Y0k
	 hMRIFJmFL40rUERKi1Bt9nJXCHrbW3eKoXrFitlp5lxGeal0Exb4tcuMx1KUe97EMdHeJ
	 iEHtEjtMTSyFB49f9600Wmctfeze/ES2EZm8Ud80wTLGWni26igvVsUDa+mL2+C40Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	b=VAuhbShI9LeZb8dVqpSGulJxVG+xWKVP1CsDaZFaL2FMn8xCLzVzQratG6cyJ84EaGv+
	 oK0ZRUyG2d1pkFoSHasWE6mZ01R505nMRahrYYt1RLyXtmrpHx4/kLFhpm+bsgPCsYM0d
	 sGASXoJK2T97Ey0AVSBge/OkzxgpITkWEjLY+hxsB9yUwQgBeGtFthltDeGVDQzoPHAnY
	 snwCrPmRCUEVLhxZtRSo9yLFOq1VUUX0rL+mH3fdTEQir6J8ctklAORa3ucNXzuZo3xUy
	 dWWsKgUZazRlYG32Nb5KdrmlQ3LIcqoeNrnK54uF4TX7/d7Bq8qRfw+T9z/JOPQegwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=QPPitBGy;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D399E60839C0
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D399E60839C0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=QPPitBGy
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2618313a12.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878390; x=1798483190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=QPPitBGyT+vMCqUleqFKZv79ywZuJDIGV1LOTHDOXhTkXvJUdCqQFuS9cDoaNBVUmD
         yc/XQzmRwHb/dnDLTAORKz9pzq6NOxdy8d87F6Zew30DLmDsxsoYsvyY/kvopDsHHx9g
         7Vwx2rEiX/aElNDHlBCSe4aPVOqARa6cQS5PCb9SFDAmG/4cjUrdsaugmMB8y2kRcLov
         MQot5g99Hdq+vxJ3cFxmJqADDvA7cNzDh8E9bmk4ytHAHS12Mv/1rBfJl8QCFXDUFk70
         AR+OUmcyAbVk4r1cu4zv9wzV8Bv3MahoWxjVUOkVzcrlAGo8LqtRFsId17YpxqWse6nr
         jpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878390; x=1798483190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=NUk3/mfk5u3xd/4nvEb+fUr22t2vKDFgUc3aMVSXyszAzSmSg28KXXtBRIQLhlOoPe
         l9SoaQACiIPVwqmFrEPsJ/Q8kUUW6xNNxN3DmzyzzJ6xddK+oXHnye8SeNOKOJ6C0p9m
         EvpA+QAOoPkcqjiycqd9GXEUwxqB1afbaFduQTl3V7V16/0qa2Ix8PshrBI4fPzTXoGu
         pJm/0oNhUxyJFE2BmoDz8jPjQgp64aChXzNxOxO88yMZE+qnBqd+qWhrAEnrORrWeKC/
         fY/VrGZPIeOoukqF9HhzUCZSaHGMWAVq2cZtOkKPdiRWaa5Vd7FHltaoXPA08GM+t3b0
         MVtg==
X-Gm-Message-State: AB4q+uFRjhUBSHrj4Paz0K1MX2WOL+6lD+whoHFNg1rNKonq5AA9l1PB
	okpqEvQW7Ao/g2Q2XVZR5xKv5l3m8/7qLNqDC59Ta1MK3SrRnjOGqOd2nWhW/gYEF1A=
X-Gm-Gg: AZFdTZeSPUlXVcPE/lDjXnLdmL38cqg706obOT92tPMcjKCE3z0ZL5pMcb3UsQ6Yd3a
	/NnpaWSFABnEFVfZxZ1N2dTtP53tY1nnhDMCsFOfPV/W3Xe0X1HgGFLpCzdHdmbRNOZInHeuSrD
	UGo8njl8eL4EBFA9WSnXj+AMifCeAyiLXqfQ8B9jyemAUW4aehsxP8jVYx5/ZStTfzu9DrlGanY
	NBvPOxU+8TqODpSDd27sbkA7G8EQjDOqgPVu9HjUs9yh6RLLjNCoZ9oF4rcP21eL6d5LhrWQs2b
	r8c0h0IzQrBSwfBA+u0ZY/yytPCnVwqszvw+OQ7i4qG4TYfkpKe3DT6lNsf1I5HYjXNzojPwfWO
	zrFuBDIBGPGk4zvGbLHYrGibIM2mqKKPhxq7lxDohQ4xC0WTs9I67ibFv80KQsxvKDMOdxMklU+
	19XAx7kWyXvZTaq5NjenB69Pc1R05aoKV378jGuL1AIxz5xvfzLMK+uRyRLKK7KGNdw1TcsuZ7t
	5VLUEVIS9CkEkWN+e9kXm0TIxtcsqtPWzu7tVFgIjtzzlN7yZC68hy8G6tJ4LdCDIJ3x3DNm6gA
	rZBGkfjDEv40M1HxOD6LH4Er5LGmOblDw1hT1qfFooo0XKpR4eLLl+nZXo7b6Ll1tJ23OZ34Rre
	6vOTfiAL+7e3IvHUult3RVXIC6pVwOs5jxrc=
X-Received: by 2002:a17:90b:180a:b0:3b9:c18e:7616 with SMTP id 98e67ed59e1d1-3b9c18e765amr5429403a91.35.1797878390180;
        Mon, 21 Dec 2026 10:39:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:49 -0800 (PST)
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
Subject: [PATCH net v4 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:32 -0700
Message-ID: <20261221183927.15351-15-gsmecher@t0.technology>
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
index 0d56466956c1f..37ca74862331d 100644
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

