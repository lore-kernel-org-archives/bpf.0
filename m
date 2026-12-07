Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675711;
	b=DyHYxxX8CS+/4wGwu+fluaYvyKbYwlQpP82b6Nx/Cyzdl8eNLXURW1A9+y+BjpsQ0zYJ
	 u1r6JGrmOzaVLZmTqvsv+Qd2azCib4PoCpQoJqxKQfPraCmwwvLUKyVWbNiaI0wt9POHo
	 edywZD1aLkHV7koy5t4AWLNrLTpXMMuKv4pg7VtbPstgQgpbLkU2EkTmVXhsLmhnG4veU
	 mPx028u+E9wVWNLHMSst2bswrGoOMZSMOgHJYH/LDLfHiXgESStL2kx1y+80PM/95HAXe
	 obcBpZh/vviewmXDtOgMHVUqY6A81h5O87dkPL/hsDpSXrMlzbbKI6LiBCkeKJXabBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
	b=kGo6FeXqLh/dY53/gb3eDrhCbZw7PuSSPFbKUUeDeHuiNSfhaB4VeGa7FQnU3u22yDJd
	 hn8P2UM53yt86y4/QQSsCXoBKEog7mW1lGlM7pG/8mDYDMe3XBQLCqy8y+nK10EI4SQcc
	 Yc1In0z6QIVjBtrcrBQWbGZp5zadzbiueIheli6nHd+LgcAtHQWUtfPL3L/tC+bIL5qt0
	 ARmkQCJXr7XDhHe83i0S4lYCjKmmBzD8q5FVxM31AR8Gv/FUx9R9pZjQK5TmH4obTYJFR
	 QvCxqyJXAOQo5oPX5mNvSOt0TWSJnLvMfI7WhKiuUnyTS5puXMK/ePj/whIheTt1YDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+QB2dvI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E3A606A339
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E3A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+QB2dvI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2579645e9.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675710; x=1797280510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
        b=G+QB2dvI22Dxl1XR59QuAMJBllFY3GcEDb1qok2miU2tWZLTlaA7ADqlDSN7+3e2Zy
         76PAG/yRtiqrMlwbkYp4WOEYzm+uzp7E3Ku3W9PmLu14ipXy5HW0A3Ai6mF9eXQ09B7/
         +sdOg5bJB8wS7bWwklHHEFEG0JeeMin1LFBfV0jfM/RdJB+Ro/hR9Z8ghjzAuHfypCoG
         zL66E+glz2h0gR5AbOaqWgf+EWf3nfmWgdANnc+s52FBi3FqvuG2dCDVRRwtqbZ3whms
         5iLw5BSZ2bP1kd+pahRyJLaoDxvyOxDgPOPSh1nnPGCmhukJx+0lUTycXjy+uyhTjU3O
         lbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675710; x=1797280510;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
        b=Agk/ZqSMcEbuRGzsdYZeYXrES86TTZ78usU/GXSbFlN5jmNwEGlehzdNQBU33bbCwF
         ARNRTeZlQe7U2n5QfWJEVitgrzOpQrcCtQIKKk2aHP4R7ahvSNU13avTEcKBdC1ETBa8
         eyrN7BAHHImRYes9QFjHxoRYLx0YVlQrNpiOGzmi92KdGAzrxJOYDgIQUjoKJTmghck1
         ClNovFcANRmkPlkZr4uYCEQrdx6JfUNIOx19tzz4H7iMslA4L9Le9CE9RZyTRuUHtBQU
         Bbs2jqrWSC3vU0M7kEPdUmElpneVxK8fXVYVxAkT6xtgMDNro6Ibw+RWkblLoZVMSpay
         zBkg==
X-Forwarded-Encrypted: i=1; AL+hErGj96xlAV8mTPzYrwVR9VnOfMtDEY/9DY1WYGMUJzIPsjl1ymzDqPfaB+1KCYEK0mqEk9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z91oNFq8gYToKbMiJMh4i5Omxcq9nkrFP84l/p0ZF0QbZXRj6fA
	kfJIgf/Jer5ck1seYXZdFj4EKNT20QHERwuUBFNbWDcHP28tNO+qWSpt
X-Gm-Gg: AZFdTZdPgVV53Lpiv5HeqU7xIaPWsNWstIJ9lVCYPs486jO3jrjpJO0mb+7u9TU2h8N
	qhXMdf+kDuiJxYKj2fC5hv3o6YRgr9uyR/WkxPHHzGseJUm0hLeSvnmPV0fLYCLpJ2KMyXSYg+X
	5LLAxg3fudAfsbldsCO0ViQWGrhNHvnGuNXHRPpoGfzFd1VhSlvXa4uqhz4bNFIl2ex+q/Sqe1e
	mroifKByZ4qM7vBPHp+DsOHM2mevqyKF7WlsdM1k6xxMGWP/8hgjByNh1YN3wv3m7w/SGONAFSs
	Zu9P42FNKJWOU2MvOhjhsqU96j2636ZN2zLZCgk7oIJ3B6wfxpJgi4WDE1uMd8YdX03mbBj364P
	152jGtbTecCnzH8Q1Vh1neBEC5y2uK+E1o0fBfp+NXsOBE+5DT1j0fYn8kM1tjKzX9BxPVqQT7J
	Q36f/2uAXTTyY9xpvqu7TD6RnK9gS/ZqOwB8eZHdum3v9arpVrBGCfH23Ixe2WY4kBJKcvN0rUZ
	YHAnL/Wxz/bU8QdiIi6ifdk+b+gmZIVtSvkFxCYaTwj6qmttK3jX+XCP/kFJWJR/IrCHFa7WFL+
	SiAYQBI+2hmnUXDD/DTlFSEncw1uHgeNUHYJx1Hsqvy0o0k=
X-Received: by 2002:a05:600c:6206:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bc06bc10f7mr13258505e9.10.1796675709605;
        Mon, 07 Dec 2026 12:35:09 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:09 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 0/2] ipv6: Honor throw routes in fib6_lookup()
Date: Mon,  7 Dec 2026 22:34:36 +0200
Message-ID: <20261207203438.433842-1-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With custom IPv6 rules, fib6_lookup() stops at a throw route and returns
it as a reject result instead of continuing with the next rule, as
ip6_route_output() and IPv4 do. Since commit 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to
fib6_lookup") in v7.1 this affects the nftables FIB expression, so an
rpfilter like "fib saddr . iif oif exists" drops IPv6 traffic from
prefixes that Tailscale (exit node) excludes with throw routes.

Patch 1 makes fib6_rule_action_alt() return -EAGAIN for RTN_THROW.
Patch 2 adds a check to nft_fib.sh next to the suppress_prefixlength
checks added by Leonard Lausen.

Reproducer (run as root, uses two throwaway network namespaces):

  #!/usr/bin/env bash
  # Run as root. Works in two throwaway network namespaces, the host network is untouched.
  # Prints PASS when the IPv6 FIB lookup skips a throw route like IPv4 does.
  set -u
  r=fib6throw-r a=fib6throw-a
  trap 'ip netns del $r 2>/dev/null; ip netns del $a 2>/dev/null' EXIT
  ip netns add $r
  ip netns add $a
  ip -n $r link add veth0 type veth peer name veth0 netns $a
  for ns in "$r" "$a"; do ip -n "$ns" link set lo up; ip -n "$ns" link set veth0 up; done
  ip -n $r addr add 192.0.2.1/24 dev veth0
  ip -n $a addr add 192.0.2.2/24 dev veth0
  ip -n $r -6 addr add 2001:db8:1::1/64 dev veth0 nodad
  ip -n $a -6 addr add 2001:db8:1::2/64 dev veth0 nodad

  ping4() { ip netns exec $a ping -c 3 -W 1 192.0.2.1 >/dev/null; }
  ping6() { ip netns exec $a ping -6 -c 3 -W 1 2001:db8:1::1 >/dev/null; }

  ip netns exec $r nft -f - <<'NFT'
  table inet rpf {
  	chain pre {
  		type filter hook prerouting priority -1;
  		fib saddr . iif oif exists accept
  		meta l4proto { icmp, ipv6-icmp } counter drop
  	}
  }
  NFT
  # Baseline: the reverse path filter passes both families without custom rules.
  if ! ping4 || ! ping6; then
  	echo "baseline ping failed, setup problem" >&2
  	exit 1
  fi

  # A throw route for the local prefix in a table consulted before main.
  ip -n $r route add throw 192.0.2.0/24 table 100
  ip -n $r -6 route add throw 2001:db8:1::/64 table 100
  ip -n $r rule add pref 100 lookup 100
  ip -n $r -6 rule add pref 100 lookup 100

  v4=FAIL v6=FAIL
  ping4 && v4=PASS
  ping6 && v6=PASS
  echo "kernel $(uname -r)"
  echo "ip -6 route get: $(ip -n $r -6 route get 2001:db8:1::2 2>&1 | head -1)"
  echo "IPv4 rpfilter with throw: $v4"
  echo "IPv6 rpfilter with throw: $v6"

Output:

  kernel 7.3.7
  ip -6 route get: 2001:db8:1::2 from :: dev veth0 proto kernel src 2001:db8:1::1 metric 256 pref medium
  IPv4 rpfilter with throw: PASS
  IPv6 rpfilter with throw: FAIL

  kernel 7.3.7 + patch 1 (and 94df5595e31b)
  ip -6 route get: 2001:db8:1::2 from :: dev veth0 proto kernel src 2001:db8:1::1 metric 256 pref medium
  IPv4 rpfilter with throw: PASS
  IPv6 rpfilter with throw: PASS

Testing: on unpatched 7.3.7 the reproducer gives the output above and
nft_fib.sh with patch 2 reports "FAIL: continue after throw route".
On 7.3.7 with 94df5595e31b ("ipv6: Honor suppress_prefixlength in
fib6_lookup()", which 7.3.7 lacks) and patch 1, the reproducer passes
and nft_fib.sh reports "PASS: continue after throw route" and "PASS:
suppress default route". The fibif4/fibtype4 checks and "address types
match (iif not in vrf)" fail in the same way with and without patch 1
in my VM, so they look unrelated.

The analysis, both patches and this letter were drafted with an AI
coding assistant (Claude, Anthropic). I reviewed them and ran the tests
above.

Mathew Kastrama (2):
  ipv6: Honor throw routes in fib6_lookup()
  selftests: netfilter: cover IPv6 FIB throw routes

 net/ipv6/fib6_rules.c                            | 3 ++-
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

-- 
2.56.1

