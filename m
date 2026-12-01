Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109158;
	b=0pYrfrj75deaRmXxhWEfazvlvMaFRlk7DfkhgcBx6kpmLakKDe1g+TmrkdTi4NJFJSAf
	 9IneuMGLPUE793BCeV/tnkXgp25w63+XjIKoIBe/MB9ymfdnhsKQ/2NvnDYxc/5b5NsoD
	 efhZw6AUqXnOis1vYOhICu3qktEoG9FNbBMbWRcyM4PO6eZFF3/1WF4BhnjmGIrBONuhp
	 /CURVxbZzvE1JpfRIBiqDFT3cNvbKUR+F2EWml52ipewQL82uBfqwsrn99H6v4oWBgSdr
	 5S1NRGu6hLU2GQrY2xGaTDWMSWdfPtovxgydIRMFlb9huVR78laM++h/Qw34z/xvHJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
	b=s/eVAvqkqdyzm8IZDHMEB5JZQ0pAAHHe/IMeoyyh6PMNqLb9+MCOspicuyUgHV99lEzF
	 GaTCQBlkUQofRROeCdoTOcCnYfm3ZeZv0XDmALBUnOVd7PeJbL+tOJCAjq6jDBgwJKPrl
	 wrnBL2TC71zC+Oxi3rCdFF1kS7+KXhcLOhvqWFsVD+zK2ZUmEk6TXcUIWIbIVewPD/5Kp
	 l/+j2sN9jKUcAIXjuX06Or2oylTHpnRoDSN9fnWlTJskXBa6HAWYFCizuR8xNld0soZaJ
	 M7FNApg1lql96U6lFrXhs+oEFfEU/fadki6nvOgXwkNGTNcDbkZarxnS50bFgRcn0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FO/A2iO/";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2720606A6B4
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2720606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO/A2iO/
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso1769062a12.3
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109155; x=1796713955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=FO/A2iO/c10JUdFZU18aR3PAnQhmaWFIRWT2+XLQdmtZdr0qpyAPeJUoQqmvIb37Ha
         G3OWZo7iJmpLF4ZrSLBDAN3RQWONB8KpMhl07rk7jOnhjNRh36paNNn1y3RDnVXIN7K6
         UxVa7DlAH9h/SgrhBCNkM4sFNJQRbzU26+KAgL8yCadA3019/E+HHkElBYXzGrLKcwyy
         iujt13qTDILZyOCkYzi2brPWIcVVcMNBi6mvMVSHnGnDpk9R+M8vy0UsARKL5Uj0XUg2
         nKi5+YADHceHV/cKf+fpVCG40zSowfmrcZUjF8fD4tDysdtWkfKFKfDNh7J+pSSQhP1o
         6Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109155; x=1796713955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=Gbd78CyBNjYUh/BgTviCB9M0K6lzZAugDsiza+NLoyCM46jNevfNLbiIt0esoBNxsO
         kpy6bUqtd9MmTiazAPmOtjuZ8T49k5R1VbYp9ePvKFr+cCUWR1Pn+FX367spW9qhaJXC
         v0Bje6yZTCoI7WkbUxYQkgFIN1IFw4wnJ6usb6GGF8YekEqY65L6+1e6IS4ksnxY+IUw
         2F3kK1699386wOoy6zmb4J7Ee1KBvpcMhb/iLCgcYTWDCCTGOcDGTmIrigA/UWPxpIF6
         Hb/Z3yDJgkd9avuyNclUvyqqLam4Mtj9SeUTfKn9JgZdcjFUjKG1RRsFGnTt1uf9eHD7
         WYDQ==
X-Forwarded-Encrypted: i=1; AL+hErGvDBvYpD1SujAVDCYblcYvNSHpJTgPLHUtZ4lUdc6aHi06pWCZAfjmoQ5YIfhZjE6mFvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+phPAuxKGTWE3lumc2KZb7EL/1I5Ue6mC+/tA8cT2Vmx2+y4Vd
	M0xGXV2Fzmfl8KaG21YfJ1mlrl+y3jlWu1Vfm4VpY47ZgrZrPenwZtQu
X-Gm-Gg: AZFdTZeO++A3bJC2ssxkowcwGKouZcB0YFMoAK/L+M1F99MFE+4Lorrrmp2WF+QO62Q
	T8EK5oP5SV0bvU9h7sfpLL4Lk1pq1z4ipWKAbQ/r6RW6ZP8ZKW3lvjYqwS08QUypl/3PICOapg7
	2np3RXZlbLwWw5FuLtKxmqsgLWmN0RMz2atiHayW8ESFNcbPv+JD+Ohm7Lc2guKv5DvIW5NzLz0
	U7198UtZ1s0b8+OT5YtymWnk9u/pxCpQLoFJOvYzRqmryoHoi6VCi74fnqqaqEE5zZb7MX6AfS4
	7MMgoBlbM7Ew9h3jJ1Wnhw8+4y0DNzA4VQ1jNwRE/RFNtg6e1gExewXMMrFvpsjb0Ks+TGAnkt0
	YMn1MULBnCSGHAHIToHo+au8dDIQfYShWJqPM1+aa9eeWHeA7obSJ0KTvAz9RLt6aghS1+iUnto
	EZEtWHDaIgyD9ivjBExn/1yOedFP+kxMCxCl1Yb961Zsk3Mh6SradUGvWqqKmrpMhj6k9m0VmYm
	Xu9y7Cz2BcTu7l/WvQDstW2JldhDJTC4Z9+T1sjwjaEtlyHCEwjSLKNeFV4OYsyFK5YqWmMEzqQ
	rDuz5VqRqt/TZJJWzKOV1aUBy+a9uY7hCZri3tZ+zxWNPVOtTjZQxAsUfdtTFlgrTZXQjQ0Rtg=
	=
X-Received: by 2002:a17:907:e83:b0:c50:a6c8:2606 with SMTP id a640c23a62f3a-c513a1cf79fmr2696618466b.0.1796109154872;
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 2/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:06 +0100
Message-ID: <20261201071206.7311-3-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

chk_channels() reports mismatches with a "fail" line but never sets
ret, so the script exits 0 even when channel counts are wrong. Every
other check helper in the file (__chk_flag, chk_xdp_feature, chk_gro)
sets ret=1 on failure, and all chk_channels() call sites expect the
check to pass. Set ret=1 on mismatch.

Three more checks in veth.sh print "fail - set operation successful
?!?" without setting ret: "bad setting: XDP with RX nr less than TX",
"bad setting: reducing RX nr below peer TX with XDP set", and "bad
setting: increasing peer TX nr above RX with XDP set". A kernel that
wrongly accepts any of these invalid operations would be reported yet
the script would still exit 0. Wrap each fail branch so it sets ret=1.

Reported-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://lore.kernel.org/all/CAG4wq-cd01i7YrcFPmma=BXUcwn_PK=wneKW=vyEBYzQ3Bn7QA@mail.gmail.com/
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index bd0d19c49b7cd..a7aa1a677916a 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -192,6 +192,7 @@ chk_channels() {
 		echo " ok "
 	else
 		echo " fail rx:$rx:$cur_rx tx:$tx:$cur_tx combined:n/a:$cur_combined"
+		ret=1
 	fi
 }
 
@@ -579,9 +580,13 @@ if [ $CPUS -gt 1 ]; then
 	ip netns exec $NS_DST ethtool -L veth$DST rx 1 tx 2 2>/dev/null
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 1 tx 2 2>/dev/null
 	printf "%-60s" "bad setting: XDP with RX nr less than TX"
-	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
-		section xdp 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
+		section xdp 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 
 	# the following tests will run with multiple channels active
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 2
@@ -589,16 +594,24 @@ if [ $CPUS -gt 1 ]; then
 	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
 		section xdp 2>/dev/null
 	printf "%-60s" "bad setting: reducing RX nr below peer TX with XDP set"
-	ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	CUR_RX=2
 	CUR_TX=2
 fi
 
 if [ $CPUS -gt 2 ]; then
 	printf "%-60s" "bad setting: increasing peer TX nr above RX with XDP set"
-	ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	chk_channels "setting invalid channels nr" $DST 2 2
 fi
 
-- 
2.43.0

