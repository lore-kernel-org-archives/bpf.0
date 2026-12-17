Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547478;
	b=SO1Ob29XK/d6GckVKx1EaVd2FQkr4MjyXsimGblYFNg3yPZYkQgfGOTjyp4YW4qTzPfn
	 bwXPXdWd4QsF7cK9u+NIj1eWXwV/5eiBVyZaZTWyQ0bW0V6T73+IoBkmuJHuijRa8+biS
	 do36FTpzsIAE8kR/v9APa6Z2N3epm6PUWwVNJc7M5mjrJtc36AKfsvkBTiYGjwo3X8FG5
	 kefzd0tYSMbPG5Tg7+exqzUHCAlclUNhqKYov209/CRxC2YiNvuCq3Oo6K4Dy+elxWsDz
	 TTDBvwUWmB3qTEUw6rc5lojUgaIfOZu+cuaYuooEc8KxZis452smmNsN5nr0GzTE9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
	b=zwD4kSWHNt8KY8Xkl8v8kldXD5ZxK9prkARlnKJd55CAqL05YZvq0ijgnEJ41M3g7rDa
	 pPIbhYbZ/P/o2sa41RukA96MQNm7fDfHA/DWthtNBUMcj7XAdqyrkK+KxNnaWDjfRKJfT
	 5fbY13WWPFEzBbrPjI5VdNDM7QmkQn1M30vYgUC9IyEHfb5Jg8BR55c4Tf0SrU9VsCnam
	 hEBuxkg2mv+hzqz5ljIVPVFTuMxg9MG3ia/wK69zyAXH8Ebmpvca5IWz6oKOJGXTLLIq9
	 zkE9Ywg7PVFqthLzCMYjqGvWxS0YZFYowjz1SjIcZvY/U0aXiDl7xBLz/SQfxYI9QAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41176606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41176606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1440646a12.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547476; x=1798152276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=SwEuE59DEsuBcNn+A8ggEeWdp2g0dA5R4wcQ/LR5sloZsfW4Ck/+ZTqkikpecmLBiS
         z6JXCGnt0RWq+AADbPFztZIvXTDp8C1mbaxJWlZfHkPcgw9cU4Ld4LPrFCHUBv5qG0hZ
         SKd1LkTD56JigLtCCFFp4LGygp5w96g/2+a97wPtQf0GCqFw4EJ3DOkesBBEQkWpqGyU
         9RPfA2SEJRwDCfvP4QSXn/WS6bORU+ZjzGqXxoS49Ku4YKbMqG50cRDac34MiyXxbQbn
         OnyUbocPh/jRsBLjmo751F2jy7IknsMdEyy9X5VEZEy6ZwrcwKb6SV6lax1Oavja+45H
         1diw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547476; x=1798152276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=duFKyXTIZ1sUNdptxlLaY9RP9hVC0A9q9JXJGV+sMPgSpxgt2PrLc0K2yq9XCmpGfs
         HemMn8nWzDsD61XPh+yK1PXHR0BKMwSefL+4J/pzwB95RRwmtQlKuC0jv51VV8W7SDD3
         jMtbonBE6/PU3/mVroDi8ER5HkjTpn6BTV3EI4hSqrXYFJsH8Wf6dvyD07O6PQEyhKej
         cKbHEsH3HcMpiBbzsAF4VXJDlw2TEDnziGHB++q3T5jmyBPvUAHCBMFknb8VsA9t0lzs
         gEUQeQOx1N0aeCydye1I/CkhrYjfnAXf0p3C3q01pUmkARaJdwCI7EYSSd3zKKw+hiS9
         0/hg==
X-Forwarded-Encrypted: i=1; AL+hErH4Y3xKefAQEIK9vyRdz8Vv+UGTxc9T5/joFHAY08V/jZ60V/jdoPc+RhsaZ8VsIKj8x4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf22h2f9jYJDPy4bdrCnd1T5lWYxdmYLS4NCMF+A+P5dxstPJ0
	7vC+bbSdInKUXcrar/LH6sSPbkKxzApLbG9wZIhSb/DNjEY1Q2nK3R44KM2yzZajzLA=
X-Gm-Gg: AZFdTZcuyi7HGARG3S71HC/iIrR3Sgy5EPPMQKKf3uU4pu1A+RsLD8w94DZ2woXbZ1i
	xe1bklubx444/cnmwahhZ3mndAEU8KovjNroI+TNq985Vesmffk7McjieRQO4DZGKjyCdMMu1Cx
	kR/VWgbtpIZd8NOTmT+L8EU7HSw6wbGITqRLPnhUtVVecvhGdSZskUDVIpnZVic4kEnZQH2fUYZ
	bsEWolE6grKdO/YZKeqwWMKw++kSQqwxSgpYIEYZBqL0vHK16sp7z4m9veV3VFCJ4PjQlTF4zI/
	eQj72M5Qloxmt8F40xpPAh3OikYSQc6FQ6FFl5KhmYJtNMxmSs86v1jukgMqqBxoYKXCQAaGp8c
	s4LuaLvXZBDiFk/OHVT/os6PNmsuYRGiIuVxkg3hyFRmYakrdrFCR5CWd7XopMSnOGfFHB2kEWQ
	vwVoEqMUS2tGzTx27gfz2JmW67nTZES/u25kE0ctQIM6zR1RMWG4YsScMUKm3BNf+ngLHARrW86
	kPPGDWzmZx5Z07QDSc8KEUazhd2btCfxM8uoU8KsVtTSAiGro1dctThVp7ufREZ4o99ZbaTxUgs
	8s9BmoNdOYXTDLefdTEDFNwdiBlgHuJIoGhoGh1Jn6kgIw7Iev9ii6sVfjh1+XMM0vpb5Q==
X-Received: by 2002:a05:6402:e05:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6cb2ed4518bmr1842817a12.0.1797547475730;
        Thu, 17 Dec 2026 14:44:35 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:34 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 2/2] selftests: net: veth: test that TCP skbs go through the peer's NAPI
Date: Thu, 17 Dec 2026 22:44:15 +0000
Message-ID: <20261217224415.51884-3-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Send TCP from a veth with TSO on to a peer with GRO on, and count the
skbs that go through the peer's NAPI and those that go to the backlog.
Every skb goes through the peer's NAPI, with and without threaded NAPI
on the peer.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 tools/testing/selftests/net/veth.sh | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index a7aa1a677916..2f981463d7a7 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -300,6 +300,50 @@ chk_gro() {
 	fi
 }
 
+# skbs that went through the NAPI of veth$DST
+__napi_skbs() {
+	ip netns exec $NS_DST ethtool -S veth$DST | \
+		awk '/rx_queue_[0-9]+_xdp_packets:/ {s += $2} END {print s + 0}'
+}
+
+# skbs that veth$SRC sent, through the NAPI of veth$DST or to the backlog
+__tx_skbs() {
+	ip -n $NS_SRC -s link show veth$SRC | awk '/TX:/ {getline; print $2}'
+}
+
+chk_tcp_napi() (
+	napi=`__napi_skbs`
+	tx=`__tx_skbs`
+
+	printf "%-60s" "$1"
+	ip netns exec $NS_DST ./udpgso_bench_rx -4 -t &
+	spid=$!
+	sleep 0.1
+
+	ip netns exec $NS_SRC ./udpgso_bench_tx -4 -t -s 13000 -M 100 \
+		-D $BM_NET_V4$DST >/dev/null
+	retc=$?
+	[ ${retc} -ne 0 ] && kill $spid
+	wait $spid
+	rets=$?
+	if [ ${rets} -ne 0 ] || [ ${retc} -ne 0 ]; then
+		echo " fail client exit code $retc, server $rets"
+		return 1
+	fi
+
+	# napi is read first at the start and last at the end, so an skb that
+	# the NAPI polls between the two reads can only lower backlog
+	tx=$((`__tx_skbs` - tx))
+	napi=$((`__napi_skbs` - napi))
+	backlog=$((tx - napi))
+	if [ $napi -gt 0 ] && [ $backlog -le 0 ]; then
+		echo " ok "
+	else
+		echo " fail - $napi skbs through napi, $backlog on the backlog "
+		return 1
+	fi
+)
+
 __change_channels()
 {
 	local cur_cpu
@@ -507,6 +551,16 @@ else
 fi
 cleanup
 
+create_ns
+ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
+ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
+ip netns exec $NS_DST ethtool -K veth$DST gro on
+ip netns exec $NS_SRC ping -qc 1 $BM_NET_V4$DST >/dev/null
+chk_tcp_napi "tcp with tso on - skbs through napi" || ret=1
+ip netns exec $NS_DST sh -c "echo 1 > /sys/class/net/veth$DST/threaded"
+chk_tcp_napi "        - skbs through threaded napi" || ret=1
+cleanup
+
 if [ -f "$YNL" ] && [ -x "$(command -v jq)" ]; then
 	create_ns
 	RXQ=1
-- 
2.56.0

