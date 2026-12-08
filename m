Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690157;
	b=yrIhBSgNIXVAOuJ7Yfuo4sxXiPC61F1T5JcdsMNp66JyC+rUBeZ+h9PLcdyKOGN+UK/j
	 2GgkC1LSo1iCznd3nklSlncXHceMtYB48Q6mA5ReKmcyyIZaEQU3/uH+NXiHNlSSvRKRt
	 4GqEM2OsDfYmeajDWnn2JQf1me/i9d7YpUhmibeyQJDBr9YFeQS0JI7q+rpp+AmlkwQql
	 25De52Qsq0qzWgpqXR4lHzqfdHVpIAurX+Go8BYt/z8xvPA1FF5wUTa8aDpzMNUMKgOZp
	 HD6HBW0cU4V4yAoOap6dYPpqD5yViV+W2vYB86Jp5O6iuUB8P6Bn4o06Ac5xh3zYQTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yQjggRKnodCyDjBqUOjNadVetNaPoDbqDsaMg75I3xE=;
	b=CkPXDvm8jEKRpJ5LcPmx8t0yHNqk0axcCnT/O3ZFVLiX1LHgDn/YTMAasFSYd4+X3NEu
	 Q05ZfrLgAdrEqrP8ayVeVAElCeLReVS1uLR0AGGez61DbyBAiPUZhIXIVKFfNT31AGCmZ
	 bmsRfoFiE4JmCXuKL1Xxp18snFg9zYqR6xgT/APulNsv8p6JOu60gGqIYH2+rg3hweLEk
	 GVQ3d/Rkts6EsBk1wtMUOo7r21rc1Iljd6yWrjbvtull4zbbsvJIaq3pP3fI9VSgOl/a5
	 yPnrzTZeLK4b7u7W+1KJiMt37+RxPruye0S7xl7hbTETk/d1+5uA1dp7St1LIAxv/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME1f8nZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D3D606A31D;
	Tue,  8 Dec 2026 00:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME1f8nZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C07D1F0092B;
	Tue,  8 Dec 2026 00:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690157;
	bh=yQjggRKnodCyDjBqUOjNadVetNaPoDbqDsaMg75I3xE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ME1f8nZeDDvKVpw2GrJfo2oyJ7adkUzDFElZzBZtP8kOhArb55j6/IztSLuMf57eH
	 Sm+CODxQVjgC1PQZrGC0WecvV3GZvbpmC5aZosOYzJ4ugziVw5DSPa2fOQ1cTbk2Np
	 JvGay5UBpVjPanuGh+gJjW1oo6orQpoQzvD/eW6HLn2hdIn4qGNhVB1Ohiw0eFzztp
	 S9BbmNSOxd1mIjMS9Es5RFaHvSbF35EOQ62Q6O7HzB9QJ9QeQ8k1d2oA/i55c8+voP
	 iKygHyX11mcytzt/iTn438dWZdW4IqMphCFof7MtXhfeydSkFMHW38uYzGQyGia7tD
	 tdV2aI031BnLw==
Message-ID: <sashiko-outbox-255469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 09/12] selftests: drv-net: Test bugs in a NIC
 driver in BPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-10-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-10-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:35:56 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests: bpf_nic: finish() coproc write can SIGPIPE main
  shell
- [Low] selftests: drv-net: missing .gitignore for bpf_nic generated
  files
- [Low] selftests: bpf_nic: read_after() leaks background TCP sender on
  error
- [Low] selftests: bpf_nic: keep_pinging() races with read_after() in
  bug 17
- [Low] selftests/bpf_nic: target CC leaks into host bpftool bootstrap
  feature check
--

commit 08f2c3deec344af03fd6da917ea06288fb69ac10
Author: Alexei Starovoitov <ast@kernel.org>

selftests: drv-net: Test bugs in a NIC driver in BPF

This commit adds a kselftest under tools/testing/selftests/drivers/net/bpf_=
nic/
that exercises an igb BPF NIC driver across traffic, live updates, slow
readers, 17 injected driver bugs, and unbinding back to the C driver.

> diff --git a/tools/testing/selftests/drivers/net/bpf_nic/Makefile b/tools=
/testing/selftests/drivers/net/bpf_nic/Makefile
> new file mode 100644
> index 0000000000000..f96caaef277f9
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/bpf_nic/Makefile
> @@ -0,0 +1,27 @@
> +# SPDX-License-Identifier: GPL-2.0
> +
> +TEST_PROGS :=3D bpf_nic.sh
> +
> +TEST_GEN_FILES :=3D \
> +	bpf_nic_bad_probe \
> +	bpf_nic_buggy \
> +	bpf_nic_igb \
> +# end of TEST_GEN_FILES
> +
> +TEST_INCLUDES :=3D \
> +	$(wildcard ../../../net/lib/sh/*.sh) \
> +	../../../net/lib.sh \
> +# end of TEST_INCLUDES
> +
> +EXTRA_CLEAN =3D $(OUTPUT)/*.bpf.o* $(OUTPUT)/bpftool

[Severity: Low]
Should this directory include a .gitignore for the generated binaries
(bpf_nic_bad_probe, bpf_nic_buggy, bpf_nic_igb) and the bpftool/ build
directory?

Running make directly in this directory, as documented in bpf_nic.sh, leaves
those artifacts untracked in git status because none of the parent .gitigno=
re
files cover them.

> +
> +include ../../../lib.mk
> +
> +export CLANG ?=3D clang
> +PROGS :=3D $(top_srcdir)/drivers/net/bpf_nic/progs
> +
> +# The Makefile of the drivers builds them all, and bpftool with the firs=
t one
> +$(TEST_GEN_FILES): $(wildcard *.c $(PROGS)/*.[ch] $(PROGS)/../ops.h)
> +	$(MAKE) -C $(PROGS) CC=3D"$(CC)" OUTPUT=3D$(@D) VPATH=3D$(CURDIR) $@

[Severity: Low]
Can passing CC=3D"$(CC)" on the command line leak the target cross-compiler
into the host bpftool bootstrap feature check?

When cross-compiling (for example with CROSS_COMPILE=3Daarch64-linux-gnu- or
LLVM=3D1 ARCH=3Darm64), lib.mk sets CC to the target compiler.  Passing it =
on the
make command line exports CC into child recipe environments in
drivers/net/bpf_nic/progs/Makefile, where clearing MAKEOVERRIDES does not
unexport it and the $(tools)/bpftool rule only clears CFLAGS and LDFLAGS.

Inside tools/bpf/bpftool/Makefile, allow-override preserves environment-ori=
gin
CC, so tools/build/Makefile.feature probes libelf-zstd with the target CC
instead of HOSTCC and uses the result to decide whether to add -lzstd to
LIBS_BOOTSTRAP.  If the host and target sysroots disagree on libelf-zstd,
linking the host bootstrap bpftool fails.

Unexporting CC (or invoking the bpftool sub-make with env -u CC, rather than
CC=3D) would keep the target compiler out of the host bootstrap build.

> diff --git a/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh b/too=
ls/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
> new file mode 100755
> index 0000000000000..656fea2abc9c7
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh

[ ... ]

> +# Send $1 bytes to the echo server of the peer, and read the reply late:
> +#
> +#   reply is in the socket -> run "${@:2}" -> flood_with_x -> read the r=
eply
> +read_after()
> +{
> +	local full=3D$(($(netdev_attr statistics/rx_bytes) + $1))
> +
> +	{
> +		slowwait "$WAIT_TIMEOUT" until_counter_is ">=3D $full" \
> +			netdev_attr statistics/rx_bytes > /dev/null &&
> +			"${@:2}" && pings_pass && flood_with_x && echo go
> +	} | ip netns exec "$NIC_NS" bash -c "
> +		sysctl -qw net.ipv4.tcp_rmem=3D'4096 100000000 100000000'
> +		exec 3<> /dev/tcp/$PEER_V4/7
> +		seq $1 | head -c $1 >&3 &
> +		read && timeout $WAIT_TIMEOUT head -c $1 <&3"
> +}

[Severity: Low]
Does read_after() leak the background "seq $1 | head -c $1 >&3 &" sender wh=
en
the left-hand side fails or timeout expires?

If slowwait or another step on the left fails, the pipe closes without
printing "go", read returns non-zero, and the non-interactive bash -c exits
without killing its background job.  The orphaned sender keeps fd 3 and the
peer's forked cat alive across subsequent tests, where it can inject stale
TCP traffic once the driver recovers.

Adding an EXIT trap inside the inner bash -c to kill the background job wou=
ld
prevent this leak.

[ ... ]

> +# This has to hold after each test
> +finish()
> +{
> +	local reply
> +
> +	pings_pass
> +	check_err $? "pings are lost"
> +
> +	echo "$NAME" >&"${CONN[1]}" &&
> +		read -r -t "$WAIT_TIMEOUT" -u "${CONN[0]}" reply
> +	[ "$reply" =3D "$NAME" ] ||
> +		check_err 1 "the TCP connection is lost"

[Severity: Medium]
Can writing to "${CONN[1]}" directly from the main shell terminate the test
script with SIGPIPE when the persistent TCP connection breaks?

When the TCP connection is lost, socat exits and closes the read end of the
coprocess pipe.  Because neither bpf_nic.sh nor net/lib.sh traps or ignores
SIGPIPE, echo in the main shell dies with SIGPIPE instead of reaching
check_err, bypassing "trap defer_scopes_cleanup EXIT" and leaving the PCI
devices in leaked namespaces and bound to bpf_nic.

Once bash reaps the exited coprocess, it also unsets CONN, so later finish()
calls hit an ambiguous redirect error on >&"${CONN[1]}".  Checking
[ -n "${CONN[1]}" ] and doing the write in a subshell (or ignoring SIGPIPE)
would keep failures contained so check_err and EXIT cleanup still run.

[ ... ]

> +	# BUG_LEN + nr, less the headers
> +	keep_pinging -s $((1200 + nr - 42))
> +	if [[ $proof =3D rx_* ]]; then
> +		counted "$proof" && ! logged ".* failed: .*"
> +	elif [[ $proof =3D iommu_fault ]]; then
> +		# In the words of VT-d or SMMUv3
> +		slowwait "$WAIT_TIMEOUT" logged "(fault addr|.* iova:) .*"
> +	else
> +		slowwait "$WAIT_TIMEOUT" logged "$proof"
> +	fi
> +	check_err $? "the bug did not fire as it should"
> +	for expect in "${@:4}"; do
> +		"$expect"
> +		check_err $? "not true with the bug: $expect"
> +	done

[ ... ]

> +	bug 17 early_post rx_missed_errors    frames_change

[Severity: Low]
Does keep_pinging() race with read_after() during bug 17 (early_post)?

bug() defers killing keep_pinging until finish(), so for nr=3D17 it keeps
receiving 1217-byte ping replies every 20 ms (~60 KB/s) while frames_change=
()
calls read_after().  Because read_after() waits on interface-wide
statistics/rx_bytes to detect the 100 KB TCP reply, concurrent ping traffic
can satisfy the threshold early on slower or debug kernels, running
flood_with_x() before the TCP reply is buffered and causing frames_change()
to fail spuriously.

In addition, 1217-byte ICMP replies exceed RX_COPYBREAK and carry 0x78 ('x')
in iputils ping's default pattern, so they can overwrite lent buffers
independently of flood_with_x().  Stopping keep_pinging before running the
expect callbacks would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D9
